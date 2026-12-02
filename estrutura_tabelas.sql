
-- ---------TB_PAGAMENTOS-----------------

CREATE TABLE public.tb_pagamentos (
	id_pagamento serial4 NOT NULL,
	id_assinatura int4 NOT NULL,
	data_pagamento date DEFAULT CURRENT_DATE NOT NULL,
	valor_pago numeric(10, 2) NOT NULL,
	status_pagamento varchar(20) NOT NULL,
	CONSTRAINT tb_pagamentos_pkey PRIMARY KEY (id_pagamento),
	CONSTRAINT fk_pagamento_assinatura FOREIGN KEY (id_assinatura) REFERENCES public.tb_assinaturas(id_assinatura) ON DELETE CASCADE
);

-- ---------TB_ASSINATURAS-----------------

CREATE TABLE public.tb_assinaturas (
	id_assinatura serial4 NOT NULL,
	id_cliente int4 NOT NULL,
	id_plano int4 NOT NULL,
	data_inicio date DEFAULT CURRENT_DATE NOT NULL,
	data_fim date NULL,
	status_assinatura varchar(20) NOT NULL,
	CONSTRAINT chk_assinatura_datas_validas CHECK (((data_fim IS NULL) OR (data_fim >= data_inicio))),
	CONSTRAINT tb_assinaturas_pkey PRIMARY KEY (id_assinatura),
	CONSTRAINT tb_assinaturas_status_assinatura_check CHECK (((status_assinatura)::text = ANY ((ARRAY['ativa'::character varying, 'cancelada'::character varying, 'suspensa'::character varying])::text[]))),
	CONSTRAINT fk_assinatura_cliente FOREIGN KEY (id_cliente) REFERENCES public.tb_clientes(id_cliente) ON DELETE CASCADE,
	CONSTRAINT fk_assinatura_plano FOREIGN KEY (id_plano) REFERENCES public.tb_planos(id_plano)
);

-- ---------TB_PLANOS-----------------

CREATE TABLE public.tb_planos (
	id_plano serial4 NOT NULL,
	nome_plano varchar(50) NOT NULL,
	valor_mensal numeric(10, 2) NOT NULL,
	tipo_cobranca varchar(20) NOT NULL,
	CONSTRAINT tb_planos_pkey PRIMARY KEY (id_plano)
);

-- ----------TB_CLIENTES-----------------

CREATE TABLE public.tb_clientes (
	id_cliente serial4 NOT NULL,
	nome_cliente varchar(50) NOT NULL,
	idade int4 NULL,
	email varchar(100) NOT NULL,
	data_cadastro date DEFAULT CURRENT_DATE NOT NULL,
	cidade varchar(50) NULL,
	estado varchar(2) NULL,
	CONSTRAINT tb_clientes_email_key UNIQUE (email),
	CONSTRAINT tb_clientes_idade_check CHECK ((idade >= 18)),
	CONSTRAINT tb_clientes_pkey PRIMARY KEY (id_cliente)
);