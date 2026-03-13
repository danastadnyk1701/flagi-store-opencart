<?php
class ControllerInformationOnas extends Controller {
    public function index() {
        $this->response->setOutput($this->load->view('information/onas'));
    }
}
