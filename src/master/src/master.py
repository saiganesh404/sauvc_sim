import rclpy
from rclpy.node import Node
from std_msgs.msg import String
from pymavlink import mavutil

class Master(Node):
    def __init__(self):
        connection = mavutil.mavlink_connection('udp:localhost:14550')

        connection.wait_heartbeat()

        self.telem_pub = self.create_publisher(String, "/auv/telemetry", 10)

        