import consumer from "./consumer";

window.subscribeToBoardSessionChannel = () => {
  board.action_cable = consumer.subscriptions.create(
    {
      channel: "BoardSessionChannel",
      board_session_id: util.getSessionIDfromURL()
    },
    {
      connected() {
        console.log('connected to BoardSessionChannel', util.getSessionIDfromURL());
      },

      disconnected() {
        console.log('disconnected from BoardSessionChannel', util.getSessionIDfromURL());
      },

      received(data) {
        console.log("data received:", data);
        board.updateDataOnReceiveBroadcast(data);
      }
    }
  );
}