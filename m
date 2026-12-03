Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7DA606A335
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bgOAbsuc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBE51112791;
	Thu,  3 Dec 2026 10:40:31 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012049.outbound.protection.outlook.com [52.101.43.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D820112791
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:40:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=corIJm1BC1l7qt+ByApFLRplbxImWbYlzhrO39bX26HSwELql7ToArIIpzNPwjOseeUmCCb671DEDVgZqm0UKmLiQtt4X8NsL4UpjGtmJBxfZUPGJ+rXlwyi2zK4IjwWp01Pihzg8Z5npUu4WhTzU4PMvSPtgRdPqjjco69fLtaHzYVs8sf0yvyvhX4iFpwLI0Z2iPGB1eFCEFrSjcqg/wyDG49LTyfNa+QqJGLzv/iKG285hf23AYK5iH1D1DQIuqC/1WuiaE48a1zupORsLDimb+gbJLVve91u4dkU5DFfRVFpCNCKZ7E97XeF457r8/k+9GfCOBVdZjU7O1xCYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EJGrsCtSQFT7gnf4TpKO8DnV2v6pXuJcx26Zo7pp754=;
 b=it1kVyOisB4wERDULNbRAO4GxBH8gSdmrFBPvUdZXX9uMc6JIBS+mfmYy6XlizCsCJgGSdkPi398fggd8FvQsIUq413A90eJyk/M2Xue1lvcK8L5V7R45iRYJGJgpt1+YXAx4sPEq91gfARtIaHtEUmOMNR2t+onVTiWZKlvI/Ui4hANo1ikNErKP0GqF8raLu1v0AagugKGS6RRzz9AyuwWp+e5lpM9QLYltmXQH5i3x5ST8R2M7OVjnowGCZ28/fZUN0db700ERVCPaX7rp4Q7htjwfN4nFn2UaFJV8AR/Wt1ZEOfZgX7HkfZnDf1QTD2k1y3Rpt+ZA7mw4DoLdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EJGrsCtSQFT7gnf4TpKO8DnV2v6pXuJcx26Zo7pp754=;
 b=bgOAbsucipNOf7vLdB6FGJMQT2n7hAXTntPMlHENU0WGkYJ+EaxuaMW9SjP8GJEF1PPVm51COruJQNbmP79Yi5jf7cKNcOQFxbl4LdOKQ70nx4lsyumtRmk1LMs/66W1pUx+wcQWNzQTd3CGs287MlPTXyU6OHr7pichZjtJvd318qqyJXjs+uAYiWnxRJQc/AU/llmp8Ny19/HwgfNItLNDmNXSSq3XeVCHHo0tyHyF6Ew5iFDAxmMwWvHJptQTd5waE7YGjpgTtUDE8ynxR0GB3p24YuB6PflbEhRB8jLEaJt3/0aU2xsUImr/Z4YJK8ehAQex65xkbnUtdZw0tg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by PH8PR12MB6748.namprd12.prod.outlook.com (2603:10b6:510:1c4::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 10:40:21 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 10:40:21 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 19:40:17 +0900
Message-Id: <DNB187E57F6R.2M5L6KR599BV@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 4/7] gpu: nova-core: falcon: select the BAR2 engine
 ID for DMA transfers
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
References: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
 <20261202-falcon-v2-4-33ed73a20796@nvidia.com>
In-Reply-To: <20261202-falcon-v2-4-33ed73a20796@nvidia.com>
X-ClientProxiedBy: TYCP286CA0362.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:79::16) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|PH8PR12MB6748:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a9cdb9b-d96d-4361-c942-08df5129d41a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|10070799003|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: p/d95HDGm39IUb1jcvbvzacuz2oZzmKDTVK8UntzNnGcRT0lfauGRemvsxD3s5tZFtOYjU9dSdmhrfnM5+DSIn3+OR8yYVG1bliSqCXCLK1mJDlhP/Nu9bbnr3N3nCg8ifp7fVmlUfuT0KzZXc19DilyZc+XWHoDDDorqro0kcNa4gtS2zKtHmuPOAmLX8nRE7BkSUVAgoeghTrzTfNwuSXL4GABbcA619YKi1aPtcwEko+peupmg8bdu2+NfWiuWEr/KSppjuAMK4+P56X/5Et6nDJfEVbU7B6DH9w4RuwfdYVgt5Yq/QWc1lEYKMJPzYUb5vn4x4tJxw9z+gOqBcvENjmnGQc/uJx957cRXhF8281AKLA9lgWh23kaPqZTzkPIYxpUVo1K7vyc/NtOxb0uTssCAAJNgr7/42Ted2cIqWo5IvzjGx3B38F3nr5Ud6Nd4thbh6uo0iD/iVy1Vqvx+CqC9LkAYuGpCa+hDAepqLlMgdVoav7DnsA+JOYkvDDL/LP2E5RZJYoby68s1ywpXqK5a1t8JKlSNgFmo7OK8bTkeureVFx8HdlA9AkniUh9Fa7xMzFrvdF3sHae9VTYuRFFbZYf2ncCIQ2PnHxd5/sxbBI7hnUEExQZSXjXhdRSDfL4YPB1mfjE/ypMag==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(10070799003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eDdTTEdydE1JK3BpQ0c4SWdxUThBcWNsc1RHVFZqRmgybGpjZVdXV3RPRytS?=
 =?utf-8?B?RjBqbU1rTmdxZG1FZmhjTGZ6USsrWjNpQ3pJeGdxdkc4ZVFjUi9rb0REVVdX?=
 =?utf-8?B?ZStlYTNGaUtJM0NwbDBvQ05PRlJSMU4rSXVHdjI1SmYwbTNua1Q1K2wrY2JK?=
 =?utf-8?B?SWNybVIwY3RPeFozMUEzVFNPSFF3eUpWSTRzRENlR0pPbnJma3dsUmQzdTlW?=
 =?utf-8?B?cUJxdTFkMnVOVE9nZUhGUy9lckc2RDY1UWpPVmRIcUFuTmJSRDdsMUZqekQx?=
 =?utf-8?B?WHFacnBOaG9vNDBpTWU0SmFuOTNnbzV5UDMweFU2cENyN1FWVUN5M0NyN3Ez?=
 =?utf-8?B?dU4yVXpQM1d4MHAycWV1VFV1aEdLVHl0OGdFeW1RZTZwa0s0RlRFbWdTb3J6?=
 =?utf-8?B?SlhSWVZsNFlpSGk3aWtZWmU2Slp6b3ZmZW5uWFhtd0tSL2Z0NlZvZlJEZGpF?=
 =?utf-8?B?bTFiaCtLTjJ5eGNaTlNBMC9nK0pTQ0RVZlg4MGZXR0JJT3pKb2s4dXJ0SURW?=
 =?utf-8?B?U21idG8vbkZtVHB5M1hMU2JzTjJqN0Q3a2l2bm10YWthZWlxb3NCVWk4ZXcr?=
 =?utf-8?B?UUVLcmM0Y0ZwVFBZelJFRDhzcUxKMHlOR1VXeXJqMUlIU3hDdVJwU1FiWk1B?=
 =?utf-8?B?bnNzWVBlYWFKK0VhdmxtK2lpNXhyNmpmMkVpYXhnbndibHV5WTQrQVB3TXZJ?=
 =?utf-8?B?YXozcndJZk5XZ0JZN3JqVnJtWnpMYW1JbHdCeW8rQi91VkJkdytQRGRSQkl5?=
 =?utf-8?B?ZVN0eThXR2VSZFpuaTZGZlJNVDB2VVFMRlJHRU1EdnR6M0p5LzlnUGVxVUdi?=
 =?utf-8?B?TnlLVi9YSGg2b0xsNjVUMitFaEFFMzRjczk1Q01uOUMrSlEwWnZuV1JRSEta?=
 =?utf-8?B?UU1vUTFrQ2FJZTNIYkNRTWNsWkQyWjd2L3EyZFEwQThWNkt6WlR6cDJySzRY?=
 =?utf-8?B?VUdGdFNsTDVJdDJVTiszVlFtdG9kZS8zMHZzZzB2dWQxbXRDV3JZZlJUbEpP?=
 =?utf-8?B?MXdaTmNONEo4ZjlaQW9CTExaWkwyWGROei91SzdkbWVUaUdST2NJRjEvS05T?=
 =?utf-8?B?S0ZUelFFOVNrMSsrV2ZLQ2ZpZ2doYnpiMjBNVSsxczdMWlNuSGlwNDNDZDZS?=
 =?utf-8?B?QlJ4aFhnWGhCamVNTUdlUHBMajE5UjRqaWRWb0hjVTRic0V5ZVY4M3kyZ0k0?=
 =?utf-8?B?SytJSHBxM0ZRbmVoUzVvVWplY1UwSWhiUXFqc3pXN1BCdTljZ1VUNi8zYVd4?=
 =?utf-8?B?TDl2YmJXSE5EZkJacVVaZ25FUTNRKytUaWV0RjczYXBaek5GbS9yU1Y3SzRB?=
 =?utf-8?B?dTIyLzZHdVdJNDhyeUl5UGhSeUV0Zm1ONGplYVdzU3dyV1BHUVpIRjNTeEY0?=
 =?utf-8?B?czA3ZW1vTFg1YS83eHdIc2dqcjZGU1A4QkhNLzBnR0dUSTRmRWRKZDZ4Zm9V?=
 =?utf-8?B?N3RsOTZEQmdCMURsUkEzQ3lJWDdrdUZhdFg3ZnowWXk4UVFBZDJ6S2ptZEJS?=
 =?utf-8?B?YUtiaGtKWWE5bUcvL3ZualJSN3M4ZmdEZGkvQUNGWkdiRnFzaEN3QWxlRXZO?=
 =?utf-8?B?Q0RBTWNhWDBBeXRaR2FrSU5KVTg1L284ZGx0eG1naER6OG1tUUtWL1YzVWJm?=
 =?utf-8?B?eHZNaHRXMUNkTmcxMmhySDJhMjF4WElQVmZ6UHZWMDcydTBjUFRxWXpVc2Zq?=
 =?utf-8?B?WG5USFRlMFI1bnNVSENVUGlBK0k5STAyZ3ZBenpvVzF4WWlON01LRmZrcTlP?=
 =?utf-8?B?OW90WjV5MCtjeGRZOSsxeGM4b2tmYWN3YmtieGZUY1JTVDk1OUJ2NUZTMU1P?=
 =?utf-8?B?UjR6N3hpcnJBOVBJWmsvM21kK09RSTRidCtDSWxncldKVWg0SkNjamp5U3Nw?=
 =?utf-8?B?NjFCd2xVdmk4SG16UGZHem5BOU4xa2RtbDRZYXFQSElKbThTZWpIbU5ORWZT?=
 =?utf-8?B?N1prVTR1ajNCcWtjcytPRHN6NHNoLzNONGVXdUhvMldpZ3J0TENwSGhqRlpy?=
 =?utf-8?B?UHJOVWpCRWVjNjF4TjJFKzlXdW4vYnBsamdWVHRiOEcrTk5UbS91ZUZac0xX?=
 =?utf-8?B?dFR5UWJqeklGVVZHMG1QWW9HbmtsTkJoeWUvYTRacGpia01HRktCQmVUc0JI?=
 =?utf-8?B?VGlzVmlkRmZYNGNRTHRFOXFEaXlRTzNRM1I0YnNJUDRaMkR4MVJIY0k0VGc1?=
 =?utf-8?B?QzJuSlZkV0VUS0F4bzFrNGladmJoa0lBRzRQdkNmeEJHcEw0N0NmblV2djRx?=
 =?utf-8?B?Tmx5ZXhhZHM2NVFkUzhzMXNad0pMc2piaXhCNDhQS1hrQ0JvYmRYazJ2aFMv?=
 =?utf-8?B?aVFEOTRNRnEzRTdiTTRlbTY0OGNHWFB1M0ZYNDFNVGN4TmxMQ2lQbFYvTjUy?=
 =?utf-8?Q?CikgwipO+MjUV5uqtU2eqOzaG2x4jNMogB/r/e/qRACNY?=
X-MS-Exchange-AntiSpam-MessageData-1: MCYp2U/q/n+tjA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a9cdb9b-d96d-4361-c942-08df5129d41a
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:40:20.9258 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: As3gg8qbfulVnKhXjXaq+pLRvoS6UPiAF9WU3Yp1BZPTveCSD9EG2eCCEXGxFXfhu07Lhcb9UNLLcnIt/QHmpA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6748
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

On Wed Dec 2, 2026 at 9:06 PM JST, Eliot Courtney wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> When Open RM loads a binary from the framebuffer into a falcon by DMA,
> it selects BAR2 as the MMU engine ID of the transfer, in the falcon's
> FBIF_TRANSCFG register. Nova-core's definition of the register has no
> field for the engine ID, so the DMA transfer code has no way to select
> one.
>
> Add the field, and select the BAR2 engine ID for every DMA transfer.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> [ecourtney: select `Bar2Fn0` for every DMA transfer, as the enum doc says=
]
> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
