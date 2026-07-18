@Service
public class BankingService {

    @Autowired
    private AccountRepository repository;

    @Transactional
    public void transfer(Long fromId,
                         Long toId,
                         BigDecimal amount){

        Account sender = repository.findById(fromId)
                .orElseThrow();

        Account receiver = repository.findById(toId)
                .orElseThrow();

        sender.setBalance(
                sender.getBalance().subtract(amount));

        receiver.setBalance(
                receiver.getBalance().add(amount));

        repository.save(sender);
        repository.save(receiver);
    }
}