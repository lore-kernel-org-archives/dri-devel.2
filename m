Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB8D606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=DhjAxGQV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5080A10E171;
	Tue,  1 Dec 2026 12:50:50 +0000 (UTC)
Received: from LO2P265CU024.outbound.protection.outlook.com
 (mail-uksouthazon11021128.outbound.protection.outlook.com [52.101.95.128])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4D5710E171
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 12:50:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ncTkxEByzoF97hUlKjNNqtm0c/02Ek3JSsmFLpq24RrRKbZimX4Ah4FzzknpIhS+U9w3EXzRdfStrAaaP4mYX2ZPUKCfmHbgnJjFKiPcs6oHX7qRW6lCrYoCpJwysa+5SdVg0wVdZXWtHJvhX1acuWrygXx3frgyPwDUWWzGowIm5cyF45yEdqump+g1UOTDbS9HA/+nxjnZ1z1gqiBY6NS8aK4gJras4muInvun9lzhEoFq9a7nZaGwHdVNbPl7v/5pD5osniDjeCKH/pRNf2dVSflHUIevNRCz1wwBn833CPgzsE9T+6E4VmoK6fb/JSNbA1FU4vw4KNDkdw/UYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NJckCITiTg7mCEkXVS5Q9P2OEvk02oVUkSEBi9MGbO4=;
 b=kAhPOFDF6Mokqyc6g9MkRUaUcmqJhsJ58pKc0o6eIO2ibeUiBuO7ooZN5gToq35s7muKZOKSOAaMajYTf5tuo8SL1iYbd0STy0w+N8fTaPtGqm5Huq0d13GG81TsiMk8vTFdZ3Eo0H2/MJLnmhDa5n0392/brXVZFGBy5B7Eqj/eGASNh4ajUdV1gj5rLCoaWMbFUrF3OOU6F4n2gOl2lzgRGG4hQDPqtO6NbF/PcfsqwuWQNmUG8ZqGg3Z6AOAFij1DDwILoSVcAs85Cdq3maeibHd6jGwXRVKeqHd6EwsI8UeFDZl+PMySgxTVoi9JUJfqZF5eQYljb+EXOWfeXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NJckCITiTg7mCEkXVS5Q9P2OEvk02oVUkSEBi9MGbO4=;
 b=DhjAxGQVLfbXKoHPJzQFl3z72wnEa+gfN7itmtxHFeJeJOUlMnqoSXHpStbgaNBDW8Bbyhpz2Ql3h5GbasJ3GTdjBDWkEY0RAlGYajwfOmJn0cgwmgy6hPtOOAgUdL9pckzdurf137JT2b7Dfh2Fg5Jzzou8avFGXyhIpb+Xtpg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO0P265MB8972.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:49f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:50:39 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 12:50:39 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 12:50:38 +0000
Message-Id: <DN9EQX0MND6O.23ZKF82ZM5UTP@garyguo.net>
From: "Gary Guo" <gary@garyguo.net>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Yury Norov"
 <yury.norov@gmail.com>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng"
 <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Bjorn Helgaas"
 <bhelgaas@google.com>, =?utf-8?q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, "Alistair Popple" <apopple@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <rust-for-linux@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-pci@vger.kernel.org>
Subject: Re: [PATCH v3 3/3] gpu: nova-core: gsp: send the PCI domain, bus
 and device to GSP-RM
X-Mailer: aerc 0.22.0
References: <20261201-nova-gsp-dbd-v3-0-3ec5deeaed2e@nvidia.com>
 <20261201-nova-gsp-dbd-v3-3-3ec5deeaed2e@nvidia.com>
In-Reply-To: <20261201-nova-gsp-dbd-v3-3-3ec5deeaed2e@nvidia.com>
X-ClientProxiedBy: LO6P123CA0060.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:310::20) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO0P265MB8972:EE_
X-MS-Office365-Filtering-Correlation-Id: e0153f89-f0a9-48fd-7680-08df4fa9b3c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|7416014|376014|921020|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261009223027099003|18002099003|22082099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: amXAeVjaCU3PMrc0f6cB3RUZer/34CJ1SdEanmh2AUkW9bdCL7b44Sj3dDynsl9P2sYRAQ3E2YbMJAnbqL5Ot4Y9maHwJ8VMkUvNhlnBd+gBdnxCbHT8gh/anhOk2dDH2cnugJco+P/rjLiXL7U6XxDf7RdaxuZYe3n7E8LalXruVSW915LdPwLWykXRTBpU7QCIOjSrV/EBpSIuI7wlxZYN7r7YvoEPicGNAUk8jJ6PD2CoX2iaJCj4CscPdCXhZDyx0qc1uFtLLtA3GuNTYkUIFQi/saRygWyxloX4Z7CFiA5KKYKzknuwsudkV7jGFn734ITU1ovqfS6UPpIsA+3h5FO5qu3ELXyn/dJPuSmaQI4wtCDlTvUbghvMSiyOYzfnxI0RYaT6i3Dsedl7UuhHyiqKL1abNM5YGwjEXlrMYwIATMKbun26eI2/puovD/4gRJH2eOBlQZAQ+zaHvDWCa35moBb0HeQHuiwxlLVBu1QqN6msYZ9m5b96lOyDdxdYOqlo0LXOPbe7LBK2Z0yiFWegltED0B2gHiPaAw5o4nxF0KJz06mqC4WHlvwLV4NonI9RJOO+WCKyPzbfTm6FCzgCP4LEXK7c5ZVL1PPeO1gztLegBhXjNAHP//XkngxhGXaY4SNvEut5JtXam8eY/6aChO2NtN16dLdh81OIARZf7DU2KuUzAu1P2Ji5yNki8fjLRsUcvOzCFE/Zgw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(7416014)(376014)(921020)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VmNrMEVBa3VNMWVYU2VqWDNJWHFFN0FlWW5INFpTeUZQaFhRZnFRS05kNUQv?=
 =?utf-8?B?bjVqeE83dEZDYUs4THNuVW1pTWdzMGlRZmllOWZEZG9TTkN5cStnZ2Q1djBG?=
 =?utf-8?B?Wk5yWjc2bFM4MUFzV0JnVkVIZ1BQcW9VNzBTUmJjdXdxY1Y0QzNPY3pBNTNj?=
 =?utf-8?B?OUt6U01ablc1eGlKM2paV3lpaGZYNk1pNk1WWUZRcVdCejRtQll1cWJ4L2ox?=
 =?utf-8?B?VFhVYTNPZFNER1RKY3FVUm9nRFNqSitiUjNxS0V3eERudExvczNvZ3VORFR6?=
 =?utf-8?B?YlYzNEtWTXUwY08wZHBpUWhLUk9VU0xVbGN2ekVmUXlhNUh5SUNNRDZxYnZv?=
 =?utf-8?B?Tit0UGFheFJZRloyQjhtSWQrdFplbHY1cEhTQjRRQlUrRmVrK1NjS0lXRzVE?=
 =?utf-8?B?YTVJWEdNZitONk1xSjRjYUhuWlJvR2J3NjJTKytjUkF1ajF1NDRYVVZZSVR5?=
 =?utf-8?B?blZQNnZyd1lNNkhYOEdTWWNQOHUwc0dOUUdhcWE0QloyTmtYeStoNnBJZXlJ?=
 =?utf-8?B?L1pHbnNJcFhhaWdpT2prYUIxdG1QRy9GcjFHYUR1aEVOSWxTWWxDbkU1Q1J3?=
 =?utf-8?B?cjlnR0lwakRrdEVmUFlWWGZuWHZORHk4b3hJUG1iUW5QajZrKzBCS2lNeXVl?=
 =?utf-8?B?ZThWTzJ5SFNHVng0VUNwTStleENzQzJuZDNaaXJqWGtpWjB4VmVJcEtpMmdr?=
 =?utf-8?B?eTBYb291bHAwN2hDeWRIOXBwNHlBbTh1eHpMYjNybTdENkhyVTJrSS9oaGMy?=
 =?utf-8?B?c2lyMGw3dlFtS0puaTUxU29kTExWVVVDUjRpMkQ1VHZhV0hKT1FSUWlFcXkw?=
 =?utf-8?B?SjNaRnBCcE8rM2hDekZaOHFzQW1NeURiREZKc29uTmplSW5OeWwwbU1JUitD?=
 =?utf-8?B?U1VLWnRZYjFnSVo4cHhxWmF2THplem83b2IrazFYdWhjNTM5UndZcjRqNkRJ?=
 =?utf-8?B?SXJRUjZncjFYMnBUQTJua2dLNU1vVU5iYU8wL2E3RU5xdUdxNlBuNXBaQ2o2?=
 =?utf-8?B?RWQzRDRIMGJKUkc0V3k5WVJpTDNXVkpqY0w5bVQ3Q3hsUU85SXk3R1gwZjFI?=
 =?utf-8?B?K1lROGM1VnBLR1ZKUFdOQVltd1E1VFhoY29tMXM1eFVHVVhTaUIwbC9lK1Z0?=
 =?utf-8?B?UkZjN051MEc2UUpOMVppYnB2MnFSSEV5dVVITDUrOUcyU3M2K2lxY1RLZ3Zr?=
 =?utf-8?B?STJhL3Y0aS9ZTmxDcjQwNGNpVUJDTUxSWFoybGw2RmwxRndOUDBNZTJIRmw5?=
 =?utf-8?B?MlEwQU9MbVM0OVR6ajcrUENzMmpMWENWaEdOOXlZc1Y3Ynlza3FSNGZlL2F2?=
 =?utf-8?B?L2F1UXY5cTViQkIzQ2lSYk5KRnZrQVljMUxaeldRS1VWaGllTEdlei9jbkRN?=
 =?utf-8?B?Yzg5WmxvTHJmZWRTWmZVeHR5bWhYTit3ZEhKdEZQRXJpTVUxR2tBa3BJOFNO?=
 =?utf-8?B?Rm1EZEdZVjBPRzJIVUx6Z1hFUCtyaWNHRnJBbURNU0NhNk1ycFJxWHBpdFB0?=
 =?utf-8?B?d3ZpWFozZFpCK21teG81MkV1eE1sR0Y4TUE4akx1RDRpSUNNUE4vUVdiTThP?=
 =?utf-8?B?c25WdjNzOWVYNXJRMW4wcmNicmIwOWFkVUpqMjYxTW1oaTB3cEc3eml2dFND?=
 =?utf-8?B?TU5OZXVCZUxIcVgxaWdTcG1NZGhrT1YxUHVscUkreDc0cUdtRkJ0a2Nra0FO?=
 =?utf-8?B?enl6YjdNcHZjMlZvUTZIVmtub1BQd1JmcEFZOVN3UUFaam9MM1BGbklIWjRB?=
 =?utf-8?B?clZMSG82b3VDSndVMjVGZWh1ellqOWh5dHZOQXlqeEJ2UURSWFV0NkFtdTBR?=
 =?utf-8?B?K2NpVXJTaWZoTXp1b1dEL2wzd3VXUkxYOENYcXJhcmdJaGtld3FVd1BWdjEx?=
 =?utf-8?B?UU1DTXpFbEhOcitLRWovZ0FVaXdrbElGYmdMcG5HazNHdEYzaDdkTGs0dWZK?=
 =?utf-8?B?RE1wVk9GeUxKVk1uMndnNnhEMm9lWVZ5OGJTOWZjTUU3emdORDRMc3NhVEl0?=
 =?utf-8?B?dWt3eXFCRWZCaU1TNnVaMmpSODVyWG43c1MvQkpJb2haQm9FZkRZUy9hRStY?=
 =?utf-8?B?ZHJHay9LWUpXOHNRQWlhN1lhckNsQUc2TDhuZ005VzAxcE5zZEs5bG5NMWlu?=
 =?utf-8?B?Lyt6NDRmeTI5Ujh0aXlWcjIyVGJMOGZRSmdHUUgzUmQ1WXBTajlhdDdRbWZI?=
 =?utf-8?B?ditKQ0g5dXZUbnNqcUdjVC84RUUweWlsME5hcEZBTGdBeGk3RXRmNG9JUW9H?=
 =?utf-8?B?Q09JWDBNUTV6VnM0d25RNlJWbnhnU0JEem1pN0tuTHdzZ3NGZHp1eVVBVHFJ?=
 =?utf-8?B?MkhicHlKWGkvekd6RkRJeVorZm1NVmh2bGNyZVlwZXhxWUxBZVljZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: e0153f89-f0a9-48fd-7680-08df4fa9b3c8
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:50:39.5602 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6trziVQHoQHTxatZ659Vlw0vxRwTFoXvKExMy1RYxXWRhuiimQv5EWelF1C4FxJYxB6qi44F1woGIP6gYIZeTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO0P265MB8972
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

On Tue Dec 1, 2026 at 7:16 AM GMT, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>=20
> Open RM sends the PCI location of the GPU to GSP-RM as one word, which
> gpuEncodeDomainBusDevice() builds: the domain in bits 63:32, the bus
> number in bits 15:8 and the device number in bits 7:0.
>=20
> Nova-core's system-info command sends the PCI device ID in that word
> instead: the bus number, the device number and the function number, with
> no domain. The two words are equal only for a GPU at device 0, function
> 0 of domain 0, so GSP-RM receives a wrong location for a GPU anywhere
> else.
>=20
> Send the domain, the bus number and the device number instead, in the
> layout that Open RM uses.
>=20
> Fixes: edcb134264f7 ("gpu: nova-core: gsp: Add SetSystemInfo command")
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
> Reviewed-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  drivers/gpu/nova-core/gsp/fw/commands.rs | 30 ++++++++++++++++++++++++++=
+++-
>  1 file changed, 29 insertions(+), 1 deletion(-)

