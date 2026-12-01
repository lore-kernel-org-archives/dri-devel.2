Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DBB606A331
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rp1hrseG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36A8910E91B;
	Tue,  1 Dec 2026 08:38:14 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010019.outbound.protection.outlook.com [52.101.56.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 870CF10E91B
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 08:38:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AwfowW3heClvo421qq/CcEKBHdevryVooXHrBNg3DiwN2v05S6ZSRa7iNHFBag7Bl0mZIDS/BO3weDc7SZXiKem2fKi37NprJCQc1GydxVdUm8tMTjiSgWdMoyK9o7KoJTvaQCrsKxtQf0b0k2wLo9aFaYhqrd8yvwgyIzyw6/XCNlg3iw1Za9hgZ3ghnZ9BDUjA9iW45z5uMP5e7ef4dVNtlggXM004yzll95bsju5U2rAM/Q5P4Ujs4thsv6Ueuhoi4Jx/ZAD71NWmW+2UniGT3uVmO+4MSRFPQNdCMga5hNNpiD2EhKmdHwsTFtMQZfuTonADPLVqaRkw2WbusQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+l0m0hSnXwgBHQdI5eW4eKUt3HXGGa0CFIrCZVVIF0Y=;
 b=Z7jE69bBjesk9ig52SkjtiGSkhcEo10kRPSqak3BPEnInNDP5xOKup1KWkKoGEHKdgG5oor4zydvzrYVB2dur1NSNWsWN6xQhXBTnlmdqvi9AHI6v/f2w3bS+LqSVQD0fihnEb3iAixSZtHBrSk26eHRUEkLpi7b4Cxco/j7aYy4oHfqye+8LSbjHC7kz1G/XqqohMyGoW/1N527BJLwZ5l7AO+fAYoPmF3cu3ld2USnSuPRh3MSaIaMAc3p7mzvTgcUNEAlFlG7vAm9bWO0Go7MUYxi8LLoNcv4h9zbvOroIbAuZAx7nuW6N5kbbgtYUE/FrSzZa8DkBHSvaDkU6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+l0m0hSnXwgBHQdI5eW4eKUt3HXGGa0CFIrCZVVIF0Y=;
 b=rp1hrseGzsuKZL/1hKZEU58xg7YHu2mHwBlXr4kycYLPnmQ7DhYWIRHyZ+62FrfUaZHO6fERV/Ozqy58y64IPjaMtY6J6bAhr5CSpXH6NrVuK4ZPwYqMvisdvgkZlUcjVqhYUH6ZX0BhejinkFXMyF7y7Dbh5QB+nWSGlLZOmXd4cJneCAay1Y4d2SoQkpGECHzCtSs0FlEAiSGM+df6LLJ93ojlP4SL7h5i5H1N6aTjBMb5Bt1R1XT6NlMT7AsY1koIgM5/FT6CedVX9tq6mLr5eQT6CMueP47xFNX3gY/VZarzSnaITwHNIGmlosYZnMsPt1v+wYzjTGivlkqTgA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS1PR12MB999187.namprd12.prod.outlook.com (2603:10b6:8:495::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 08:38:05 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 08:38:04 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 17:38:01 +0900
Message-Id: <DN99DHZUOTLU.25XBICYOMA3ID@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 07/14] gpu: nova-core: firmware: use `zerocopy` for
 `BootloaderDmemDescV2`
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
 <20261130-falcon-v1-7-cb94f87b5674@nvidia.com>
In-Reply-To: <20261130-falcon-v1-7-cb94f87b5674@nvidia.com>
X-ClientProxiedBy: TYZPR03CA0013.apcprd03.prod.outlook.com
 (2603:1096:405:1d1::13) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS1PR12MB999187:EE_
X-MS-Office365-Filtering-Correlation-Id: d482994c-75cf-4a49-1bbd-08df4f866ad9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|10070799003|366016|23010399003|4143699003|11063799006|18002099003|22082099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info: 9c285mDhCiOqFvDCP0CHOSRqeXCrCfo5qQWVrdOg3QfZi0WaDHCwLItZHHt5HJXXETgdZcsTckL6o0YMLymDn0hsfzWgJa80VzsSib2MyM6YbAmOfVDaV3CLS2Eun4f8Gbiw16sxSmaOaxB/DOOxQ4+xG4VT9QM6kEEdsoH35rqnfgkTPHdshuy3JzwX5Rf0zX4ttbmsW66klnpOSWJ/HP/1Y2JBz8QgdPeWMXmBRNM0f84IqzgKhB762O2Y4aYNYZvumtW2xoXqkGkIlZc6A+I6y3/lyWGejvN2UpUfmQY3Awzxv+fsUei8u3w/XUo18KCNHGt0JmuTrMdo4yBmdmkLQbrLygAPODvAl48QbqtrHZ73NrLHfHZ56v1yARl6rfr6/ox/8D9ptcxVn6kWIgdhD28Y/22MhuUg9keM6YUQXNyyLhNgPoDt96uBsnIfnXURPE5taVeBiYxaJwsN84ZRmjzSuwOreB2dc9d4z+G2V9ZVMsBBnVtWfx7BEb2+rcdMNTJqFThkcoD2MLOilRUqF/0ZWb33omO/nw16oSIfgGd2ryEWPPGxg7hzHJSKNMkVwXMNmFu3Jsf3Zgl/N64p0BGmMOTF4PrlSGW6w80FOngsFOb+2dFd4wNpni0vc79kz9oZkhd4bQQTanpDxcouu9MfhZi2S268QNxO5Bg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MjgzSURUYkhlTVlnQThGaDZGbkRLTHBTMTR3eTFWTU1SUHdSY3hKRHM3dnBk?=
 =?utf-8?B?Wmh5RTVuMkhaQzdaVkhHM2k3VGhzb0Y2OEVSdloyenNaN243QXYwUHpMZXFs?=
 =?utf-8?B?UWRpTmtpUVNVMzQ4SXVET3c4c0pYRWFkT3B0UUs3dXRrNnFhT3F4M1laVFJm?=
 =?utf-8?B?dHpmNytWUHM4L2c3MTFha1JxcmJ2UWpVcFViRUNCeHhrZ2pCeUhZNHhoeHVv?=
 =?utf-8?B?Z0RZZy9xbzhJenF3NGZ0S2ZwY3hRVVBIY0loNzlWM2I0YmtoV0RHTU9ZSUZW?=
 =?utf-8?B?dGF5NkwrekZVdWFtOWFUUjVsaHZzejhyajJES2w1bThYT2Q1QUdmZDdqL0dh?=
 =?utf-8?B?NlYwRi9EN2ZHQWlvL2FGV2FFUDVuV2htQWhPZzE2REtoUXh1amZ4SGkrN1Iw?=
 =?utf-8?B?UUdlYld2Qk5vZEQ1NWdZWVBma0hWYXFsRGp3OG5JeEdSSkpjVEVJY3Vwcnc2?=
 =?utf-8?B?TW9BQjBOMnRZNXhRUUl3MnJNSHJDYStremhjSXFUUk0rVkNHcGN5THhuaTUw?=
 =?utf-8?B?Sm56d2lwYmJoUjE0S05aSzBCUU9yK0s1M2tGU3F6QWZkWDhScXlBZmlzQkZH?=
 =?utf-8?B?Y1FvekdHV2NOR2szWDFrL0xsWlFIeFNtcThELy9mZ0RxOFhqVVJYOXRacG45?=
 =?utf-8?B?U0ZyZmZOcHloZXNpQjllWFhtVklMbXNHb2d6aGRqQkhiOHFhVXZ0NTJ1eHFl?=
 =?utf-8?B?OG5mNVQ0aFU0TnZpOGJsSDFGdldETisxRVlvcTFvNSs3VC9Gb0o1ZklWekhr?=
 =?utf-8?B?Q0haZkNTYk5MOTdKZEo1K2pCanY0VEhrRUlqYjBXZzc4cnltZzYwZWMyMHh2?=
 =?utf-8?B?MEZmQXUxb1liUjVIZnpGd2trbjJwZGs4RmFZZzZTcXcxM3p2dmhqendmRDZB?=
 =?utf-8?B?UlgzRlZJQ1hxbjZQMndWQmxEUEwrUVdyWEJDUTJUMjE2L0xDR3B1aVBaa2hm?=
 =?utf-8?B?MFplMHh3TVZPczJ0eXQ2TUVoQXpRV1lMckh0dlVMZC9JOGpXeW83N1J6VGMy?=
 =?utf-8?B?YkhoN09ZdmNkWXl5ajhvRTNHaHFucEtTdFhEcytEYjJmWHpWTWh6cE5paVZo?=
 =?utf-8?B?ZThVUFFHMHhZVTh0ckRWZzE3VENKSm0xS2xPV09CTlFJWFhPWnVpMFI2M05E?=
 =?utf-8?B?K29CWFltRm1FOTBKMWVibGFsSXNXUnY2U1pPOFhzQmw2S3JLTXNzNlYxOEpw?=
 =?utf-8?B?RDhna1pjVS9palV2TEJNcWlCcnRrNXNLWDhpN0xrdkF4MVFRVENuU05rcm5G?=
 =?utf-8?B?Tk5ZTG1mZFkzS1ZBa2dPc3lLT1NuejVjdVRYYnRNaWY0QXhGN09wc3JBYWYv?=
 =?utf-8?B?VTB6L0lPUFZiaFRyTTZKSmFTWXBhazd0aC8yV3llU0lOSjJ4QXhNV3h5UStB?=
 =?utf-8?B?NktyaTRxNk0vR0NHUkgrUUlMZWZpMlQ1d1RlMlVhYmROT25MYXZQVCsvM2hy?=
 =?utf-8?B?Q0JrZHQ1ckV2aEFqWUFRYVJRZ2N0TUp0Q3EwOEwxcGMrV2xSMUcva0dvaTd4?=
 =?utf-8?B?aFRLOXp1M3I5QjhTVDlYYkNId1c3SGp3N0tNTklQNDVxTFEyVGJTTExYdTZy?=
 =?utf-8?B?akR6blZDRlVFS3lwZkRxa2JyMThxWnJQNkdpZVZhVU5PandBZU9TRTMrTks3?=
 =?utf-8?B?bUJVN3VCbitrRzM0aTV5TEREcEUyVVRWUStRb2JaTldMYlMwT25oVUZKWU5P?=
 =?utf-8?B?YkQ0eCtFU3JMb3lwNWZzRmdCZUZTQnlKdWVXSWZyYXhlOThtaXJFaEZJV09G?=
 =?utf-8?B?VHBvUUM1eVExOHh3MFhvRUZraTQ0ZEdNRzlDQWd2S3BFSEYyRW82OUxsRUNI?=
 =?utf-8?B?a0dXZXhJV01lT3RCSjV2NDlPWThLVGF0UnVLbDJOL0RUSFA1SVJFVVY4WG83?=
 =?utf-8?B?TFZxZTBDWHNRSHJvL2ZCelFWYnJCVmdyZHRVeGtLWU1CSjljNmlzbnNPSk9h?=
 =?utf-8?B?OXJ5NTdiVGkvdGkrenc1eEpvSm5lUlBVU3NXS3YveXdSVDQwbWlNNzFvMnl4?=
 =?utf-8?B?RUZpajQ2S29lMkJKbWdjRW9Vc3NiZ0NDQm5uOHpTNUNqYzh6cVlRTTViTVVu?=
 =?utf-8?B?Wi8xZFQySE4vdGUwbFhzV1YzeVRXUUdFZ0pmaE1xV09ZTlNUS29YYjBNTWx4?=
 =?utf-8?B?RzhBd0FrdThyN0N2UE5TSmovWlh3Z3pteGRseGFjOFAzdkh0a1FNNXZZbmNw?=
 =?utf-8?B?ZHEwcXRUTFBkMERpWVZqZEJYb3JoUElwOGJzd0xzWXp3Z0hmalFQK3NkZWtL?=
 =?utf-8?B?bWZPdjJwaHBqaFNES1NCYVNsVUxvTzBVWStCRFRPam1JaXh4R25rSURLSXpn?=
 =?utf-8?B?RlV1d1pOMXRKMUpxNllscXd6bFpnRXhjbXhKQWtCVHozcUJZODZNaDJnVU9U?=
 =?utf-8?Q?QByJ69ivnpjrMg9DbPuyV08ptsRZ7p/sC7jq9H1Ztpj2i?=
X-MS-Exchange-AntiSpam-MessageData-1: I7B8vWLtTrKRNw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d482994c-75cf-4a49-1bbd-08df4f866ad9
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:38:04.8019 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZNyqVJ7nDtR+H7UptLCtcWYQw6d87LE2BIK96OnFIoiKUXmhNKW5QisvyDcdno4f3WcYYTEwuwIgJu1gbJF67A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS1PR12MB999187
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 6:28 PM JST, Eliot Courtney wrote:
> This removes an unsafe impl of `AsBytes`.
>
> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
