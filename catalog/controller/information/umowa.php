<?php
class ControllerInformationUmowa extends Controller {
    public function index() {
        $this->response->setOutput($this->load->view('information/umowa'));
    }
}
