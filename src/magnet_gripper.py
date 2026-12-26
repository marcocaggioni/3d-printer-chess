"""Electromagnet gripper for a stock Bowden Ender-3 Pro via OctoPrint.

Drop-in alternative to the upstream string-and-claw gripper: same
``from_to`` / ``remove`` / ``park`` interface, but pickup is a GPIO-switched
electromagnet instead of extruder-motor extrusion. No cold extrusion, no
filament removal, no firmware change.

All chess pieces must share the same top height and carry a steel disc in
the top (see docs/electromagnet-design.md).
"""

import time

import requests


def gpio_magnet(pin=17):
    """Return an on/off callable driving a MOSFET gate from a Pi GPIO pin."""
    from gpiozero import OutputDevice  # imported lazily: Pi-only dependency

    device = OutputDevice(pin, initial_value=False)
    return device.on, device.off


class MagnetOctoprint:
    def __init__(
        self,
        host="http://octopi.local",
        api_key="",
        a1=(26, 38),
        field_size=27,
        piece_top_z=45,
        magnet_z_offset=0,
        travel_z=90,
        park=(230, 230, 150),
        tray=(10, 10),
        magnet_on=None,
        magnet_off=None,
        settle_s=0.4,
        move_wait_s=6,
    ):
        """a1: x/y of the A1 square centre in mm. piece_top_z: common piece
        top height. magnet_z_offset: magnet face position relative to the
        nozzle tip (negative = face below tip). tray: x/y where captured
        pieces are placed."""
        self.base_url = host.rstrip("/")
        self.headers = {"Content-Type": "application/json", "X-Api-Key": api_key}
        self.a1 = a1
        self.field_size = field_size
        self.pickup_z = piece_top_z - magnet_z_offset
        self.travel_z = travel_z
        self.park_pos = park
        self.tray = tray
        if magnet_on is None or magnet_off is None:
            magnet_on, magnet_off = gpio_magnet()
        self.magnet_on = magnet_on
        self.magnet_off = magnet_off
        self.settle_s = settle_s
        self.move_wait_s = move_wait_s

    # -- low level ------------------------------------------------------
    def _jog(self, **axes):
        body = {"command": "jog", "absolute": True, "speed": 5000}
        body.update(axes)
        requests.post(
            self.base_url + "/api/printer/printhead",
            headers=self.headers,
            json=body,
            timeout=10,
        ).raise_for_status()

    def _square_xy(self, x, y):
        return (
            self.a1[0] + (x - 1) * self.field_size,
            self.a1[1] + (y - 1) * self.field_size,
        )

    # -- moves ----------------------------------------------------------
    def grab_at(self, x, y):
        sx, sy = self._square_xy(x, y)
        self._jog(z=self.travel_z)
        self._jog(x=sx, y=sy)
        self._jog(z=self.pickup_z)
        time.sleep(self.settle_s)
        self.magnet_on()
        time.sleep(self.settle_s)
        self._jog(z=self.travel_z)

    def put_down_at(self, x, y):
        sx, sy = self._square_xy(x, y)
        self._jog(x=sx, y=sy)
        self._jog(z=self.pickup_z)
        time.sleep(self.settle_s)
        self.magnet_off()
        time.sleep(self.settle_s)
        self._jog(z=self.travel_z)

    def remove(self, x, y):
        """Move the captured piece at (x, y) to the tray."""
        self.grab_at(x, y)
        self._jog(x=self.tray[0], y=self.tray[1])
        self._jog(z=self.pickup_z)
        self.magnet_off()
        time.sleep(self.settle_s)
        self._jog(z=self.travel_z)

    def from_to(self, x0, y0, x1, y1):
        self.grab_at(x0, y0)
        self.put_down_at(x1, y1)
        self.park()

    def park(self):
        x, y, z = self.park_pos
        self._jog(z=z)
        self._jog(x=x, y=y)
        time.sleep(self.move_wait_s)
