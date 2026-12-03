Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7107A606A332
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 22:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=Mz6F04o9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBAB0112A12;
	Thu,  3 Dec 2026 22:13:26 +0000 (UTC)
Received: from CWXP265CU008.outbound.protection.outlook.com
 (mail-ukwestazon11020084.outbound.protection.outlook.com [52.101.195.84])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA6BE10EB72
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 22:13:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cCi+H9lpPviFR+mNtIh+nULOM9td2IiZy7s83UkKVvyWtb3P2s61fzMNXEQs9LgZHeRIyTLIoT2eH3A5uQZcCBlMHmvp13WPwFWH1SnHji1o2DRFWyqStBbkq0w9i9lZVjIz5WrDE44OjsFp2UxR50xR2EExDfoviUBaRodXCYLiG72p+A2GraYnN968hb1Dr83a2XnrQEBtzCVMRNX5F27PHNmX8PPZH6BCGP9+DUWc+YzHYwfxUh7KwtpvnbgiEcmgjDTW/DL+HQPgaOp8WVfT2hY5NRt/e8obnUu3b6wWqv1JaivsBggztINSrqmI2CDLRg4U2OymzkKPKifo0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y6FAO2YqdPEqGrzguxVIs//eif8nRub4gRxjPuylW2c=;
 b=emZa3GBHygNvDVqNL5xvSA2OEfT/MtS229KECfN1itE4uf8Bu+JiRlA8YFOziCu/4rsNy4GeWp0xp9czkV+yrltrZjIArIY5RCZfvYHaTOh7Ii/syx9IWxkY29VXREjXEfFAQE0myKV+vJKVgxuxc7upQ1cRZo/UzF/OOQzajljoBezSY7TGsbf/wXLoM5spshCPeToOSWWEtcFHbx5FzY4UQH1DS/YF2a3/zkgNr+S2+9gH/e4bpZC9MN+LXlHE7r7vZDxtOK+C0P0PyBbwFBS+b0SsmNlatVAdLAQZfjq4y+aV8nhl2YAFYqG2xCfNn9c7C/mhvhuvkvPYO1+nQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y6FAO2YqdPEqGrzguxVIs//eif8nRub4gRxjPuylW2c=;
 b=Mz6F04o9qCXZfPjFMu2XOhnRdyndYt36ucRlyW+RUlsEZUezsEGEqr6SgNKwcGuGFMhr4tyQCiOEt8zpyu/PT6G4rofcH18/eCnx5Z8fyuqG4fB4qJiQcbr3mIxv+WtvpLhTEcqn+qx/3dhbOBncjdJYU2GCGZvV3QjYfMa5Rak=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LOYP265MB2048.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:110::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 22:13:18 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 22:13:18 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 22:13:17 +0000
Message-Id: <DNBFYSV4GLT2.1FCAE4NGEB1UF@garyguo.net>
Cc: <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/2] gpu: nova-core: mm: move TLB register access behind
 the mutex
From: "Gary Guo" <gary@garyguo.net>
To: "Danilo Krummrich" <dakr@kernel.org>, <acourbot@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261203215019.2870117-1-dakr@kernel.org>
 <20261203215019.2870117-2-dakr@kernel.org>
In-Reply-To: <20261203215019.2870117-2-dakr@kernel.org>
X-ClientProxiedBy: LO4P123CA0480.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a8::17) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LOYP265MB2048:EE_
X-MS-Office365-Filtering-Correlation-Id: 85411e88-70cb-4d9b-3bf2-08df518aa239
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|10070799003|366016|376014|1800799024|261102123227099003|261021123027099003|10067099003|261021121427099003|261009223027099003|56012099006|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: oICVQBqTGA+tDXE73jVTDpWdSQDnT052+CBojqK472pQsE8H5dfmwsrr7XhEJZOP5hbAhAFy9wkeKqNOFZS5pSFjo6uCHjz1Gc0g6MQd0YQf4hX7XaCLdfwjvgL5lIrPTNlXnzaTB26NAwjKlKD9A8kY8JktnZSN/HF0H8nLM0H7DLnB21slkzgboDjzipVZXR5RNH7AQo5k6tt64lKrN+twxU+66ZdlJ6ffYKi6tn7dMLAHmoyZUb4JKTwMIGCWVSIxGe9jdHycgBUmpHC4H/y+4nTlxv6bCADk5kN4HdubBlWJ2ZorcG+1eP1F49/MrKU6OTSMiOzUFlu1b6cpRZrfjE5KARJIgcuOisLaKP9Jlmj1hlENY4mTAJSzhF1SlB/zyAZDeAeenoUPOoVJpM5qNdRMjqCMKZ1VEUZH29n1FfK88nYUpUQsugJUs1T8zkcKsU9OoJ3TuEwMotDvUHyy3QyOfRfq/Hk86EabIq08OnuL8nF7JU7wLAckSCojw7yuA4ZaQtoDgtNXQaaSX+vVhKnQGXV3zihtxdHI1hbvo7vdPLf6sM4Rt3En2Hk3g4hWOSj6QVTQWThMXhLYHE3/1dgvC/08tC+akV3mWl3o36jrYB1IGg1Uxb0jhkDj
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(10070799003)(366016)(376014)(1800799024)(261102123227099003)(261021123027099003)(10067099003)(261021121427099003)(261009223027099003)(56012099006)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q1I0aWkxM2JJS1dPTktxR25pRmpBVWNJd3FKVFNyaSttM3FPWnBFVTlvZjc5?=
 =?utf-8?B?dFl5MjhEdXpkWW9BL0duSUhkVW9GRjA2d0MyeVd2aDFPa0syaEZRTXBCMkN0?=
 =?utf-8?B?WStkQkJGRFIwNzR4SXA5YUlQUUxBRjBaRjVkUjZjRUR0TFpzbnJ4QVhEODAy?=
 =?utf-8?B?WEdrVEN3RFlnYSttbEdNTTBlTy91YkU1ZTdZWjBtZFhQTk5wSG9JSGRFWlli?=
 =?utf-8?B?UUltZ2YwcnhnRWxwSEpiRWRYZ25sOGpCdHYxMzdzK3JpMEhlZVFsakNHbDFt?=
 =?utf-8?B?OGdhUnRtWmNCOFdiWHZnUkZIRkZ6U1hqdGVlMjNzOFVacHNUcXFjUFdyNm54?=
 =?utf-8?B?dlpPL1J6K2JQZEJ6TFptcjZKNEw2dlhYeWwvR1IxcGl2WTVKSTN4SnhjK3B1?=
 =?utf-8?B?OE9HQkc3VDN3Z0J6aW56TEpYbDFiRVVESTgxdWNpZnVvc0dxcVZaREVIbmEz?=
 =?utf-8?B?VW5BcDN2cm56TFJzZkF4TUtXTE5oSEpBM253cWdJa2lGaFlWcFhhZ0cwTlZS?=
 =?utf-8?B?U0pBS1R4OGw1TjZtcHhmaE5LQXU5c2xEd0M3UkFJU2JPNzdPUFN1UFJOb29j?=
 =?utf-8?B?Tzd6MzVzMi9jNUFISGkrQ0hrZlV2QWRRdXNwZjdLVEIxM1IrOFNWVjRlOXFK?=
 =?utf-8?B?YUhzL2ZTdXRxSjRaMmVtY05sVUNyWjB4dldyUjl5YWhBMXVYWmhsb0NQaFR5?=
 =?utf-8?B?a0RQQUs0ZC9WYjJDSEVXUlB6QnlSdnhLNUNtUkFtamNmNTRSK21aS1BhbWpn?=
 =?utf-8?B?QXlyVFhtZXpPYk9uS3ZCeTM0U2lEYll1bEs0b0FoajNudGZWdGZUdzF4bFYw?=
 =?utf-8?B?dk9rRHFiQlNWVFBpbEVKdzJ2Y3hXeDFTODdoaGRCcjc4azhGREkzWktnaGpz?=
 =?utf-8?B?WUZUZlI3aGZpVkxBU3NPNmVNUFNSbDJGU3JHWGk0ZzhQNW42Wkl5T21KaU5J?=
 =?utf-8?B?QnlkeEZqWlNOMG1ZSmZGOXhMMjBrRUd1L1haT1NpSVdWTlk5bGx6V2NhUVlz?=
 =?utf-8?B?MXVxZHFleGJMS3pmSktlN3RJanNDazVWQk11NGdLc2hWS1diOVB2UFhhNlA1?=
 =?utf-8?B?RTBzUmplUGFST1NHSkxuTUdNK0NTUkJHYXF1Z1gyNTVDQzJvQko5aFV1VUZv?=
 =?utf-8?B?QWNQaDJ2aVlJczZrOStwRlRHeU1qUXVseEVZeG9VdXIzK0dMVW5qZjM4Z2d4?=
 =?utf-8?B?VEkvTVB0TTR0b1dEZUxyK2RIYlNxVkRHbys0VVhRaVp0TkV5Z01aa1dYRDdo?=
 =?utf-8?B?VjlqSDJVRVVTaVBid2V0Q0lrMW5oVnpHWWwrM3MxOVJwTkh0L21JTkxySTZy?=
 =?utf-8?B?UnhCM2pBVS9lWFlGK3plZk9yT0JrN24zRFNURVhvZmZaYmdDcTFISHpNeEhh?=
 =?utf-8?B?KzlHK2hCcDA4dWhUZFkzbk9uWkZwZHFWN0RIRVRkdlpYeitxdCtYTFlqb3dn?=
 =?utf-8?B?MGxUaFZqUjYvSFJJYmMxVWVmeUpodWJZUW12ck4yTU4yZFFzcEFCVVhKT1hO?=
 =?utf-8?B?Y01HWVgzNGMxOXlyVWdkSWdNYnVIZVNyVENoYmFSTEM1YmdsU09HZWRmKzlF?=
 =?utf-8?B?V1pKWW9aWCtaZTNQd1JoZUNqMkljNk1ZVFROTE9mZnVjVUZ1dWRsbHFGMU83?=
 =?utf-8?B?enRaY0doNDJjWnZSZU1JV2lrMzNNZzJLTzJXaW1KUnVxWGFtSVlMbmJOMUht?=
 =?utf-8?B?b2Nya0V5SDFja3pPZkRuRllLQUc5MGxpTjVuTk9ZdGVRbFhDQ3duK0FiNkRW?=
 =?utf-8?B?Z3N2Zm5CZm9GNkhTY0ZIYTlZb1JIU2xqTXIxYmFld0l4ck5KSzVGaHRrWFVZ?=
 =?utf-8?B?R0JSQ2hEdW94SmZnbzhaQUEzanVBK0paaURENTVkTktkYlRyY3laUVVXZ2Ev?=
 =?utf-8?B?WnJsN1QrbGs5by9OWWNQZ1V4VTNEZW1kaHRUR0xWcisyS1BrSU9tQ3ZheXhT?=
 =?utf-8?B?cmRZWVdUcTF1Slh6RWNJWWVkUEhyMGg1aDhSSS9qZWUrSzBEUXRmWHgzVlFp?=
 =?utf-8?B?dmZRSGZBOTgrK2RuZDZaNEdKOGovQ0tWaVl0N25oUmxXdWVqRjc4U3BkMnlx?=
 =?utf-8?B?T0FHVUJZeis0RkZzdmNNZkJFcFYvMHpRaysxaFZ5Q1Y0Mk1tUE1TOGJYNkFm?=
 =?utf-8?B?Yy9lVnpSZ0Q5U3REcFRkMmJNZjBIeXJIMDlveUg5bnhPVTYwZTlxUnM4dWtK?=
 =?utf-8?B?MWlPd2xYQXhpeW03ZEZVT2IzK1ZLWmpEMHZEMENZZ0NJblp0R3lHU1pjN2VY?=
 =?utf-8?B?SE5qekg4aFEyL0ZmUzFhV0N1MXpXZFlMRjJuRjR0NVhxK3JkM3l5US8vV1Fu?=
 =?utf-8?B?THhMb0kwKyt0TkNRdXlzUmMwNnMzNmR6Ti8xN3owSzRBWW5FRmtXUT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 85411e88-70cb-4d9b-3bf2-08df518aa239
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 22:13:18.1048 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HJFOE/W6FkY2HGDVuL4daCcU+JMbD1xUBH2M5aZ0dYd0tIPilI24jPFNa2PBYjEloEcbVoTsyytw4e4o8uxs2w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOYP265MB2048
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 3, 2026 at 9:50 PM GMT, Danilo Krummrich wrote:
> Store the BAR reference in the TLB mutex and use a with_bar_locked()
> helper to serialize register access. This makes the locking requirement
> more explicit (e.g. when adding operations such as fault replay and
> cancellation).
>=20
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

The use of existential lifetime here looks okay to me.

Acked-by: Gary Guo <gary@garyguo.net>

Please have Benno and me is the cc for use of "advanced feature of pin-init=
"
because we're keeping an eye on it's been used in the kernel. (As mentioned=
 in
my PR to Miguel
https://lore.kernel.org/rust-for-linux/20261012184429.1613374-1-gary@kernel=
.org/)

Best,
Gary

> ---
>  drivers/gpu/nova-core/mm/tlb.rs | 70 ++++++++++++++++++---------------
>  1 file changed, 39 insertions(+), 31 deletions(-)

