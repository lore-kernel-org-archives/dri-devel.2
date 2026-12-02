Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D814606A689
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LiFo1LMy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6881D10FBCA;
	Wed,  2 Dec 2026 06:41:52 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012050.outbound.protection.outlook.com
 [40.107.200.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32BDA10FBCA;
 Wed,  2 Dec 2026 06:41:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AWlU0XCIMTsfUdxwuCihQUuyjCaX2Ah+iKBRt1YL+6FVfa6bQNdJq7HZAQelqLjHR+KY0lDI1AWFJ7koEXp6RWmOovq/CRjeTFzr5dTVmxHakml8uViNHGqzTFg4D0jsh2+BEM1a5qVZjGrx1FKZlOtbfJ+KZKMPIve3hRtrHPgWNMroJsZq7CffsLmBYuzSy6XIuM0i4F8ccJPIK0UbmO8eW5GJZk7A6Heu6X0ZpRf17EldPQddZnELoxPuPQuUP8DlvWOqPWJkWYgdqJKqH14lZPpmESQtPnNiGlbF/t1i0oXnl5OnneOi2rtOzBtnH0PyfgnPBfzoJMIUXsFUbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mUtqTTdlV6b6pm003m/UwNZwJ20pSlzsLB3ZbBx4TvE=;
 b=MSuJBZQnYxGcGllvDg4j6m2uEImsaIiLCCaYd7TXIZnVVzETuA4MKcjsW3UByie8b0QkW0qZ2ENg2uPL2TQ5V8QuQYdSHd0SjssQNuwG1zQB363Cvx13n4Vtmb6nR55EJAxBZ4qmSIAyp2Db6dLscBZe1zwp2rEcf4EIStbZOYAV80u3AaJaTHmM64uXf9UmtNOz+xXapvjRL3NaB86F0s6Brh3NQu5pb/jQq7GAyBQj4YbUJ7pCTFcjrTenlWdBPrfSPygDyicahSlNpCu/MA8X8c68LiHAhrQyWW+n6K/aa09iLbypGa678nGnIRht1iXKythNzO2QCFghGWQP8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mUtqTTdlV6b6pm003m/UwNZwJ20pSlzsLB3ZbBx4TvE=;
 b=LiFo1LMyeRYbV8ELWUc1H2Ik2g96ZrpVvuDJ59JMtD3T0klXkkWOqKrLB8hH78WywjEcP2Fvb26sb8UbPrhSk/lR7zMR50mzUXV1J6QGUIJ2PwnMBe5lHZghlFJd8CbD55shG74cX3D1XPEezKT92GMZKrvBgoOiP0f/xE9hoC7cC/2DSm7ZlId4AT1SPTTWhW9LJAY0AxtcVsVIzMhp/YAQZIe9qQBUcu4A56+RQHf+8RgJdIDZW5Odt/+06f2tCFmehIptxaDrwdOXDIpx8adBlHpEZ5MgqXGLX2gtTPSqfBfyp6Z5PspBeEdVWIyF6o7kmJZGxUbdWsbwkPYM+A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 CH3PR12MB8548.namprd12.prod.outlook.com (2603:10b6:610:165::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 06:41:39 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:41:39 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 15:41:36 +0900
Message-Id: <DNA1IWIQ5829.1I6QJ0XPRTZN0@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 13/14] gpu: nova-core: gsp: add the r000
 load-and-execute bootloader handler
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
 <20261130-falcon-v1-13-cb94f87b5674@nvidia.com>
 <DN9HSRX45WY8.10YMY1HZNLXM1@nvidia.com>
In-Reply-To: <DN9HSRX45WY8.10YMY1HZNLXM1@nvidia.com>
X-ClientProxiedBy: TY4P301CA0053.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36b::17) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|CH3PR12MB8548:EE_
X-MS-Office365-Filtering-Correlation-Id: 787ba4df-4d7d-4677-9a6a-08df503f51bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|10070799003|1800799024|10067099003|56012099006|5023799004|11063799006|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: 7FKE3wZcTkcONhxFRha2F5dRiI6YRAIlceOZF0O2en+InDtccySlBzR+30H2W/CjFMhbx8TpPYtCbDDDOeD8WPWO9B13x5ApjdLSqmcpoPWXR/0plFS5koqCj2j+WuqLgShpqKJQK2rrTUUutuk7m2BHhpW4b2O/3DpwZl52B3Ynf5pGSy81czSnBxqj4btM07xgyMx6VeuCsOkgLspXmB6/kFn1zesiFeb5ELiBVFPTEDhb1Q7S13ZB69QEkurJBXiEeYpw0rCoPGx254KDeMqTjih+Gtgz09HmkfBKWBxPE1Gvv1ii3Scy+9D5n4ZsDXum14+I7vA/P2cy394GVpdPSuBLwr82CHf3TG+NSm9OZsiMbJZQYU2+i8Z+TUIde9tC3jYdYADpIhVHnkfoLtez83KDyEMWGdLwpFTn6R4mCPoeunP2TJS5YRDVbfjblRWRXeAkukUEb9rhehfq9BVulAPM4EbIDB/1rHJUI7p3M5yMIhd7kE79/dRSwhwLGc2dS7OkjGJEq2kjoZv/5+8hEQftaMpo8iuwqdogdHjz4+pWqsyl2lMlADYqA0xesvRQGw1xvuFwgiMtM4PucgPtZbAi86F7q7Lcm3RX4rN+/hbTjSmoYRirLpp9p/KgB8KXQNw2h7sGYrLgSB9tE9SCn81s/8uFJ/pW9hGmZL8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(10070799003)(1800799024)(10067099003)(56012099006)(5023799004)(11063799006)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cnVuNzN0ZkwzWUlMVWd2LzFHNEE5V2FzN2VWZzJKV1B6dWlYMHE2ZEJnbHBL?=
 =?utf-8?B?ZkJ4TXpQOFZINXJwSE9XT3VNajZVS05PSU1DS1kyd1ZsRmx0aHZ2WkMwKzkr?=
 =?utf-8?B?ckRDZFgwY3htRG5kTnhEUTVrZ3RoRXRwbVBkUjQ3QXBCNGlOOFlIZW00ZTdo?=
 =?utf-8?B?dksxZldNdGNOL0hIeFBCblNWbnJWS2lpYnZPcWJiZEMzcVhYcjJCcWR0QnRu?=
 =?utf-8?B?TDBORHZDSEVMLzJwdzJMWE9KMStIMmdtMncxQWZySXFiYTlXYlVpUUFsWDU2?=
 =?utf-8?B?VkwyWm5TQkJlM3FPQmN0OGJFcTlHN1Y3dTh5OG1RS0pmNHBFMlZwdEpMdjVS?=
 =?utf-8?B?SDRPZlJIVkV5dCs4a2kwaW1Nc21tOUx0Vk85OFlRVFRqYlJnWmhRdVZZWmNW?=
 =?utf-8?B?RHNNR3FFajNjRTZpNlA5b2xnK1pmTmlJVDQ4SnRIbHZFaEhySVZNYjBLMXhY?=
 =?utf-8?B?d0NWbUlaTGtkelNnWER5WWhPS0tYL3NZYm16YzZ4a0Fwemh5Wk5NS050cENw?=
 =?utf-8?B?eHNhcEd2M0JVdk9zMGJUV2xYN0x0Mlh6Rms4MDNvMFcxSlFrTzVBZmQzdGJG?=
 =?utf-8?B?TkxaZUduY09WK1NUd1UyMkZNM2pJaEl3ZnZrTTVna0FjbTVwVEhsWDRWU3JR?=
 =?utf-8?B?TG4rQ2RzQlZtUDljYmJTNnFwU3dCSndFd3piMmh2Ry9wcEJqSUxjalJBOEhj?=
 =?utf-8?B?Z2RqSGsyZmNBWlFPKzN2MFBwNUcrRS8rZW9ISXlQNDFMNElXVXJuY1VuMUlD?=
 =?utf-8?B?Yk9jRk4xaTAzRnZIdHpXWnVCZ2QwSXVzektMU3dReWRadGNtN1hheDJZWm1M?=
 =?utf-8?B?U0I3dkRwVU5UOUxRck0ySG1OU2Qwd3dKem5zR0ZLd25RcVk4aVc0UjAzWTlm?=
 =?utf-8?B?UTZ5RWpyUHphY2RwblRzYTlOMUJKWHB4NFc3M0tLb0lFS1l0eG40dWttbFRh?=
 =?utf-8?B?TmovaWk0by9zK0kzVmVmTFFhU1RKS2JHSEtPWWlORnZheXh6SzFuRjVmTDhs?=
 =?utf-8?B?OHZHSG9FYURBK1RsNTR2dkhvNjZvQUZKSTltT2Nmc0tCQnlDZEN3TkdvWWpQ?=
 =?utf-8?B?M1VHSFpLNG1vTXZLbjRtdVlHcHJBWndRWTNqUnRnT0NHa3V3dHM3NHErRHUr?=
 =?utf-8?B?L292M0psMkJ3SktVMm05UnhCVS9ScXdtci9pZXFNK0hiSjZPWXREWW5PUGE5?=
 =?utf-8?B?QXJBZE1pam1SeE91M3hoZ0U2a3hvNXAwM0RJUVVKSFVWY1dxeURaZ0FNUFhr?=
 =?utf-8?B?dmdaeDB3bCtxUnVvd3R3SjJzWTNncHZUWjR3UllUaWVBNjMrd3E0NnZOaEpo?=
 =?utf-8?B?REU5UjlrTVF5M3pxR244MW9zb3VEZGtGd3N6UGVYS282V240MTg4NHZubE9B?=
 =?utf-8?B?SENaSUdxNXRTWjhMUkMvRi84MEFPREQ4QXdLbjFvNVJneDBSMnQ1cVI2OTdq?=
 =?utf-8?B?UlhjMEsyQ3RWZFNzTTJoRUNCMy9QaEErU1dDb3o4alhscVN2RUZiUGJmNGhI?=
 =?utf-8?B?SW1ZMGVKaVNmT3ZJOHBLSTVORlpocTJqdTZUYThEN2dBVlpRY2hMZjQxSUFH?=
 =?utf-8?B?b0pzWGsrQWFLVCt0M3YweE1mR1hmRXhaYzZpM2lmL2l3SllyUVBGUjdFa1dK?=
 =?utf-8?B?SExJcUVCSExva3hBUFI5a0lRT0N5aUZHek9uYlpoTDR2bXJOOUpRRTI4ZTRE?=
 =?utf-8?B?MUt2THI1SCtXenRJUTFzSEtaUUdsWVZONUNJcU5jOVVNM3Q2a0xDSTgxV1hB?=
 =?utf-8?B?M3czV1luNUpjQWVMb2U1NnRJbzMrRjg2YkJ4N0tCSnpva0JpMXgzVWw3MlVX?=
 =?utf-8?B?MWM1R0ZCNTdhLzkraGZTUHRGa0pHWGlJb1F2VytlUFowWkN2VEdxclpMai9y?=
 =?utf-8?B?cFFjVW5KTi9FazRrdmh1TFhiM2psaG9uQkJGY3ZiYXpXZWNwRGRDd0ZBVEgy?=
 =?utf-8?B?OWtQOEg2SlZETFdPRGdjUHptYzN3Z2xQSE5QVVBXaVlwdXJubUNDWTFmU2l0?=
 =?utf-8?B?a3FKYlRHRzJYakhzcER0U2JnckNVcVZyZW9FWis1ai9jWnkyZ1EzOU1nZTVa?=
 =?utf-8?B?TUZWdnBrT0lTZ2ZxZE96T2swcFg5bElVbStqcG52T0RlSm5KdkNjVFAxQjc3?=
 =?utf-8?B?bG1TTXVYVXFRWjJaeFMxd2h1Wmw3Q3J3N2owWEJtOG9oUk1ndmlLTjJtY1JO?=
 =?utf-8?B?cWY4aUhMb2MxL2NESkpHKzRkc24zSit0emhDdjliNmt0QjltWGhtUnRTZlI5?=
 =?utf-8?B?ME5uQ2p3U1FvSld1bHV2QnRrNC9ncDRPUGFvWkd2TjNVNDlDdjZ0YlRVVmtx?=
 =?utf-8?B?YnlERFJLZk1jSCtmaGFWOUNxY3JqVTZVSXVuWHdsQW5IT3c0S2s1a0dacE5Q?=
 =?utf-8?Q?VV/CK2pJ1RcR52fGqY0Zj861opHdslKO1icrn0jCDaSx5?=
X-MS-Exchange-AntiSpam-MessageData-1: /QL3mRL5l4dQKA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 787ba4df-4d7d-4677-9a6a-08df503f51bb
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:41:39.6926 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xUqvhMWgPpUQrxtKndKBj/cdMp82ur97WJd0CWDlDDCnM+YpfrlQGzZ/C2adcd8L/tAVXw74jf0wB81nQspcvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8548
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 12:14 AM JST, Alexandre Courbot wrote:
[...]
> It looked a bit sus to me that we have a function handling a generic
> bootloader event that can fail because there is no bootloader. And
> indeed this method signature cascaded into more complexity down the
> r000 switch (notably by introducing [1] and more churn during the
> switch).
>
> If GSP-RM (a trusted component) asks us to run a bootloader event, this
> means we are capable of running a bootloader and there is no reason to
> second-guess it. WDYT of the patch below? It simplifies things a bit,
> and these simplifications then cascade into the next patch and the r000
> switch.

Yes this seems better to me. Thanks!
