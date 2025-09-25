<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class MY_Input extends CI_Input {

    public function __construct()
    {
        parent::__construct();
    }

    /**
     * Fetch the IP Address
     *
     * Overrides the parent method to prevent errors when running from the CLI.
     *
     * @return string
     */
    public function ip_address()
    {
        if ($this->is_cli_request())
        {
            $this->ip_address = '0.0.0.0';
            return $this->ip_address;
        }

        return parent::ip_address();
    }
}