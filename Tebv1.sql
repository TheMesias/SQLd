-------------PRUEBA DE CARGA
----Filtrar IBANS por IFI
SELECT Id, IBAN, Name, DocumentType, DocumentNumber, AccountType, AccountNumber, Status, CreationDate
FROM dbapiadmintest.Panapay.Client
WHERE IBAN LIKE 'EC___257%'
ORDER BY CreationDate DESC;

----Consultar las credenciales de un cliente por IdClient de la Tabla Client
SELECT IdClient, [Type], Value, CreationDate, Status, UpdateDate
FROM dbapiadmintest.Panapay.Credential
WHERE IdClient = '94608755-FCD5-4D8A-B33A-005CEE000A87';

-----Consultar trx Desde InstgAgt(Origen) a InstdAgt(Destino)
SELECT Id, IdDebitedClient, IdCreditedClient, IBANDebited, IBANCredited, CurrencyIndicator, Amount, AdditionalInfo, ChannelId, ChannelCode, AgencyCode, TxStatus, ReasonCode, AdditionalReasonInfo, AuthCodeDebit, AuthCodeCredit, AcctSvcrRef, MsgId, OrgnlMgeType, InstgAgt, InstdAgt, EndToEndId, MsgCoonectaId, TxId, GlobalTxSts, OrgnlCreDtTm, AccountingDate, TransactionDate, TransactionDateUTC, XMLRequest, XMLResponse, ReasonCreditCode, ReasonDebitCode, AdditionalCreditReasonInfo, AdditionalDebitReasonInfo
FROM dbapiadmintest.Panapay.[Transaction]
WHERE InstgAgt LIKE '_205' AND  InstdAgt LIKE '_209';

-----Consultar las trx con timeout
SELECT Id, IdDebitedClient, IdCreditedClient, IBANDebited, IBANCredited, CurrencyIndicator, Amount, AdditionalInfo, ChannelId, ChannelCode, AgencyCode, TxStatus, ReasonCode, AdditionalReasonInfo, AuthCodeDebit, AuthCodeCredit, AcctSvcrRef, MsgId, OrgnlMgeType, InstgAgt, InstdAgt, EndToEndId, MsgCoonectaId, TxId, GlobalTxSts, OrgnlCreDtTm, AccountingDate, TransactionDate, TransactionDateUTC, XMLRequest, XMLResponse, ReasonCreditCode, ReasonDebitCode, AdditionalCreditReasonInfo, AdditionalDebitReasonInfo
FROM dbapiadmintest.Panapay.[Transaction]
WHERE ReasonCreditCode LIKE '9%' OR  ReasonDebitCode LIKE '9%';


-----Borrar Data de usuario del admin por el USR_ID de FRW.SEGURIDAD.USUARIO ------
DELETE FROM [PMO.ADMINISTRACION].[USUARIO_FORMATO_EXPORTAR]
WHERE [USR_ID] IN (8350)
DELETE FROM [FRW.SEGURIDAD].[USUARIO_ROL]
WHERE [USR_ID] IN (8350)
---DELETE FROM [FRW.SEGURIDAD].[ACCESO]
DELETE FROM [APB.ADMINISTRACION].[USUARIO_CANAL]
WHERE [USR_ID] IN (8350)
DELETE FROM [FRW.SEGURIDAD].[ACCESO]
WHERE [USR_ID] IN (8350)
DELETE FROM [FRW.SEGURIDAD].[CAMBIO_CONTRASENA]
WHERE [USR_ID] IN (8350)
DELETE FROM [FRW.SEGURIDAD].[USUARIO]
WHERE [USR_ID] IN (8350)


----consultar external trail los N ultimos de una Entidad
SELECT TOP 15
    JSON_VALUE(ResponseBody, '$.GrpHdr.InstgAgt.FinInstnId') AS ifi,
    [Action], 
    MsgId,
    RequestBody,
    ResponseBody,
    CreationDate
FROM 
    dbapiadmintest.Panapay.ExternalTrail
WHERE 
    ISJSON(ResponseBody) = 1 
    AND JSON_VALUE(ResponseBody, '$.GrpHdr.InstgAgt.FinInstnId') LIKE '_205'
ORDER BY 
    CreationDate DESC;


SELECT TOP 200
    JSON_VALUE(ResponseBody, '$.GrpHdr.InstgAgt.FinInstnId') AS ifi,
    [Action], 
    MsgId,
    RequestBody,
    ResponseBody,
    CreationDate
FROM 
    dbapiadmintest.Panapay.ExternalTrail
WHERE 
    ISJSON(ResponseBody) = 1 
    AND JSON_VALUE(ResponseBody, '$.GrpHdr.InstgAgt.FinInstnId') LIKE '_205'
ORDER BY 
    CreationDate DESC;


----consultar por entidad y hora
SELECT 
    Id, IdDebitedClient, IdCreditedClient, IBANDebited, IBANCredited, CurrencyIndicator, 
    Amount, AdditionalInfo, ChannelId, ChannelCode, AgencyCode, TxStatus, ReasonCode, 
    AdditionalReasonInfo, AuthCodeDebit, AuthCodeCredit, AcctSvcrRef, MsgId, OrgnlMgeType, 
    InstgAgt, InstdAgt, EndToEndId, MsgCoonectaId, TxId, GlobalTxSts, OrgnlCreDtTm, 
    AccountingDate, TransactionDate, TransactionDateUTC, XMLRequest, XMLResponse, 
    ReasonCreditCode, ReasonDebitCode, AdditionalCreditReasonInfo, AdditionalDebitReasonInfo
FROM 
    dbapiadmintest.Panapay.[Transaction]
WHERE 
    MsgId LIKE 'CB%' 
    AND TransactionDate >= '2025-07-30 16:00:00'
ORDER BY 
    TransactionDate DESC;

----consultas resultado debito y credito de un transferencia.
SELECT 
	TxStatus,  TxId, GlobalTxSts,  
    ReasonCreditCode, ReasonDebitCode, AdditionalCreditReasonInfo, AdditionalDebitReasonInfo
FROM 
    dbapiadmintest.Panapay.[Transaction]
WHERE 
    MsgId LIKE 'CB%' 
    AND TransactionDate >= '2025-07-30 16:00:00'
ORDER BY 
    TransactionDate DESC;