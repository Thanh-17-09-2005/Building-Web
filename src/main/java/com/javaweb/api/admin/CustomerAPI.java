package com.javaweb.api.admin;

import com.javaweb.model.dto.AssignmentCustomerDTO;
import com.javaweb.model.dto.CustomerDTO;
import com.javaweb.model.dto.TransactionDTO;
import com.javaweb.model.response.ResponseDTO;
import com.javaweb.service.ICustomerService;
import com.javaweb.service.ITransactionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/customer")
public class CustomerAPI {

    @Autowired
    private ICustomerService iCustomerService;

    @Autowired
    private ITransactionService iTransactionService;


    @PostMapping
    public void addCustomer(@RequestBody CustomerDTO customerDTO) {
        iCustomerService.addOrUpdateCustomer(customerDTO);
    }

    @PutMapping("/{id}")
    public void updateCustomer(@RequestBody CustomerDTO customerDTO, @PathVariable Long id) {
        iCustomerService.addOrUpdateCustomer(customerDTO);
    }

    @DeleteMapping("/{ids}")
    public void deleteCustomer(@PathVariable List<Long> ids) {
        iCustomerService.deleteCustomer(ids);
    }

    @GetMapping("/{id}/staffs")
    public ResponseDTO loadStaff(@PathVariable Long id) {
        return iCustomerService.listStaff(id);
    }

    @PostMapping("/assignment")
    public void updateAssignmentCustomer(@RequestBody AssignmentCustomerDTO assignmentCustomerDTO) {
        iCustomerService.updateAssignmentCustomer(assignmentCustomerDTO);
    }

    @PostMapping("/transaction")
    public void addTransaction(@RequestBody TransactionDTO transactionDTO) {
        iTransactionService.addOrUpdateTransaction(transactionDTO);
    }

    @PutMapping("/transaction")
    public void updateTransaction(@RequestBody TransactionDTO transactionDTO) {
        iTransactionService.addOrUpdateTransaction(transactionDTO);
    }

    @GetMapping("/{transactionId}/details")
    public ResponseDTO loadTransactionDetail(@PathVariable Long transactionId) {
        return iTransactionService.loadTransactionDetail(transactionId);
    }
}
