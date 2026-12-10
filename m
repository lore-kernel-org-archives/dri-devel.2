Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D48606A329
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y9eLEd2/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 484471128A8;
	Thu, 10 Dec 2026 08:27:43 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012038.outbound.protection.outlook.com [40.107.209.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B36651128A8
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:27:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R4wTAhEP2bj5P+n3RRQYQaXHZkMIT3UUmF2G9g9gF4CUsWcrnbIFm55qBBkUUWGshw92bz0EsJIANfHqemJiGotGMeLAPMlNUYvbBZ0gUOby2laNTugPGO4H90LSwkNw7bOy1ln7JEsWht9aMt6rwskCqS7b+qRRMyMAzIuhIJgknhANGe5d1WKAnFrlW9K3+PDvDO617++WLtR6kzpKffnXFwN9R4DDdnj4CjJILozt8mmE/adcUxqEHI8blr52xUMN32wasXSaFanBeIvmaC0kPHBeHuPQXAiX+aI6Z66mMhwQVuG1J2DwcctOEZHus5xNOHz3YizQWX0K4jeQmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T8iWFo8k9aLaPlFuEy2oe/WxidcVixX98Vfv95op03c=;
 b=IMl5vs44qKIwk7No3VMuwsrI9bfOe16ypoOy1/EvlH3/1aQOIpeYip/fnXGakO3cD9HAAyV6GkwgpswSOg6CN4R9+fB3DENlAMck7tziGASs035QYF/fgDu8lCUX1LGlM/zQ/LTqCRnvn3wKIOm4MLXEVvqk+RqMgNpy9cjYn609R4VQiTaSn3ZZlM10QxjOttNXs24m4cD+GCdyL/Mt5LVveDLeC2NTFifwBd+L9pXLlkmuq69eHHmjktoQVEMfheVDTspPX4wwjFVxI6bt3kPXx/DbMmlXHM23jQzrAsxz8z0QNRpGxJ4pvE+/OHjZS45nrIVJ0vFFVQpY5cInmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T8iWFo8k9aLaPlFuEy2oe/WxidcVixX98Vfv95op03c=;
 b=Y9eLEd2/L8AIg5aQLzK020Nrtsdav2lyrtvVtt6uXieJegA+B2uI5LkWwMq/qDGWcAdQjer/A0BYyPwrBZL7U9TBhh/H1EtBD0zuQ2JqVAUCpa2n0vIfROsp32Y4v51iWmTBhECeu+9ZbkMT+FYm3G4u+IINuHiohvxi0our7NkZUEDbjbPnNtNIsh3n7Sxq0Q4yepAZMKgkduXU9ig7Fw6ah8SOsmZeBp95zGT+1zHjTxZdsxrnnYPIgH+Xe822WplUt31KEFcw18tkXDBmcs71GJqnj0HgIlxzCrifxWPKdZ4o+YE++Qk2AukXvLxXabR7V+0X9khs3iSfbPNlvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by PH7PR12MB5927.namprd12.prod.outlook.com (2603:10b6:510:1da::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 08:27:33 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 08:27:33 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Eliot Courtney <ecourtney@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Timur Tabi <ttabi@nvidia.com>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-nvkv-build-fix-v1-1-72b42a776511@nvidia.com>
References: <20261204-nvkv-build-fix-v1-1-72b42a776511@nvidia.com>
Subject: Re: [PATCH] gpu: nova-core: switch NVKV dead_code attributes from
 expect to allow
Message-Id: <179689123777.1068885.15871964763916838317.b4-ty@b4>
Date: Thu, 10 Dec 2026 17:27:17 +0900
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TYCP286CA0214.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c5::10) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|PH7PR12MB5927:EE_
X-MS-Office365-Filtering-Correlation-Id: 11c52d98-0271-4ec7-cc30-08df5697700c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|23010399003|376014|366016|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: VDa5qHNF20vN8s4+T2ueQ++nikbbBTk8iwYz+nPWq/doKlQKnI8jHweOyY7InhvQ5xGxwpjMS/09+3Ta4JPRXHkmQ0Rq6B8jvauTxrk+ehFdvhqiwXagAv0Rzd6Kmb5rIH0wK3w5C1tPIX6DwD308GZP74A3XuW+D7pGM5kD7ErmjeMI3K+rnVvNSkwslv+Kdzof+4Mid8r4VrNyUxRFccYX20f443DMVV+lRDMYXXpQxg3/6BmmYz67P2/eK0NstKoGKhVa9+k1PNVOOACMWv3ESS1h/q0juPGdnI5DwZ+C13b149S3etnUNelrQdMVjnMcnaZ7h+98zX7BX3cNRHgKaLfLIQdc8FHZPG2lCr7/xvDcK7dMHgTi+eax4+nqxpQcM8ZFBXL7pjCM75TJ7+B52u8qzHCAXhZb8r7S4W26N2fwIkJn7vGP0xMrEokj7UMv0ihvBV4nz0CEotxn7YqScnaPzIHL4NhiktMOy90sVNPV0/Xgm/M0Mlf27IVJYqWN0FJl1xsjnA14aDA3uYYGeM6pRvbYb7wqKHPRB204qr87thQm0njD0pb+/gbL+vGSiR1UvB9H+HkKVCshLU/Nh1CVuh6mY7CgwJsAWVrwjJcLMBQCyWA69bBGQ1w4jQ+VYaD5e43iELD2EXQXfeacSl96ceJxBA/SZldDjE4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(23010399003)(376014)(366016)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aGloODRxZzExSFE3Q3dxTmxxT3F2c1hsdnd4M0pHZTBtWWZoK0gvK3ppclIw?=
 =?utf-8?B?Q0IrMW4vZk0zQnNsZzlDNlZnVnI1cWJ6bW5uTngyZ2toTzA4aENFTmlpSzh5?=
 =?utf-8?B?QkhSY0tTRHg1SjlzejFjVmJmSmVoMU1hRHZnU1YwZThaWmtkYjUyc1I3MmtT?=
 =?utf-8?B?N0FKaTc5Yk5QenpxN0ZTUUR4WHdmN2lTSmtyTDJ1aFJsV1Q3NDFOVCtrYStH?=
 =?utf-8?B?Y21rOCs1WE9XanQ1RzZ5M0g2SUFZMzRLTVFXeEJnREhZT2pFNnVPOTJKeFlZ?=
 =?utf-8?B?S0Nvd1V1NDgzZnNIZVZWajlqZThkelJPTUd6NTNvakM2REJTdzYvYjkya0tG?=
 =?utf-8?B?cjdRakJROHBlMjJsUjFSMmVOTVc5cXBCaUpNR2hxUEUvbmI2dGk0UkNCZDJH?=
 =?utf-8?B?MldXWEVwQUdNVVE4cS9WMEZ3ZHp1b3lRV09IdEk4S3VhbXF2K0ROR0MycjA2?=
 =?utf-8?B?TWp2MGRZN0R4c3RONXpabUpkUi8yeHdrOXlZbFZmOThQSmZuSjZoeGxKQlls?=
 =?utf-8?B?QnQ0RDFENllXTGJ4M2U0bHE1eU9XeW9CeDdFTWFRaTJBdWhET0pQRU5maGYy?=
 =?utf-8?B?QlllQWZDdUZrcjU4OXZXR3FvMnJXREIyaEdjM1FVdnY2elNtVlFOTTFpOHpP?=
 =?utf-8?B?UEFhQWNkOTNwdjVocVNLM2lHYTF3ZlVxaXlTbzdIMXV2eU5CMnFQbzdReEI4?=
 =?utf-8?B?ZXVaUnAxM0VUajV0YlBhRk1KM3ZQWmJOSnZ5WVp4bDNkdDZBYUJxMGZLTDR0?=
 =?utf-8?B?enZiQVhYazYrNDVreCtDVVdWT0ZZKzA2aUYxREk0aGJ1T3NzOVRONjZVSkdj?=
 =?utf-8?B?Vlc1UkNHbkNmUEtHUzNkU3NOQUFEWFllTkJ6NXorZ2E4YTY4UkdUaFA1Z2ZT?=
 =?utf-8?B?THJaWXVPcCtVeHdsdUVNMVR3SXI0N25rN1J4NWFlanJNNHVhR1UwWjJkVWNI?=
 =?utf-8?B?aWdKdG1IQnlxWkNYQ0ZUd1l2TUYwZ0FOWmdUWW9aa3doSEFIZFpwQzZmNWxM?=
 =?utf-8?B?aEFHOEs5Y3IwRnN1aENkRzV5T2RsTzFNU3BXT0RBRSt3R0tMejhuR2NiWnpk?=
 =?utf-8?B?Yzc1YmNtOTdyOGVQQTdDWkEyTElzcjVCK280TXRWemR0cmw4S0xJRjZ2WTBL?=
 =?utf-8?B?QmtFUnQxam9yR3NFL0FGZGFTcFZra2VDQ04zbWY4aTd5c2ZVLzc2K0VGL2hq?=
 =?utf-8?B?VitLVG9HazVZZ2JUMlRkV3U5cFg1US9oUWduOEdNUXBGVnlQMFF2Ykt6RnI0?=
 =?utf-8?B?dmhFZER4a0k3YjJ0SE1JV0x1TThIcHVkY1B3VmVlY3F5MHQrdUVTMkNZRlpP?=
 =?utf-8?B?S2ZId0NUUHBVWW9adXo2ZHV0eXc4VUlTSmNWVS9PS1R2TVE4MldUNk1WWUhx?=
 =?utf-8?B?Z0JJRDlSbUNLK25NajRjM2Z6bjhMU2c4d24zMXpqYVltekRZcWU2ZjdwTTFu?=
 =?utf-8?B?SHBUTXdNTHZkcENuWittRFhkZ1FKOTBKWG5vZXEwd3VVRS9qbHpjMGVubTVF?=
 =?utf-8?B?Y1F6dVUyWmxGWklaeUZJSkpVZ3B6czdaUmpXMVdkcEM5TldPeFhEaXpXZUhK?=
 =?utf-8?B?cHUxbzg0dEZ1VjFzSUowcTVOZ2dkVkdHcmRXSXp5bit3TFU1aWErWEdkQmFo?=
 =?utf-8?B?TXZzMnJqanlJSmwyNzRyOGVLdDUwcEFHbDdiR0hrTERtWGt6bk9qRHpGL1g2?=
 =?utf-8?B?UG5FWEYvQ2YxT2J0MTNNV3MrLys5L3FoV2pwQkJIU1lLRXBuQUp2dGxldVdm?=
 =?utf-8?B?QkFud1BONFJiVjJhcWoyRFlrTkxYZkN3eW0xV1N5QjdDMDBObHVIeFZMWFhq?=
 =?utf-8?B?R1JwYnF5dFNIdmhqeFZ3NkNhYmFQc004QWt6Q0xaemxLeUQ3RkFRQnpVekJz?=
 =?utf-8?B?YXhZWmR5M25uUFAxeTNJb01kYTVBR1JVV3ZIbTBmRXdEMkJTUlhkYWJTYzVh?=
 =?utf-8?B?SlZ6QUpOa1RLc0NWb3ZHTkdYU1p3L0hxZTdxNUJDWWx2cmVXcnM2Q0dnK3pK?=
 =?utf-8?B?TzhNcjFrWlc5WHhIZFFXZFl6REx0ZjRjc0pUbHJWcU5KNE1EVWpSRFVkeURS?=
 =?utf-8?B?eERSK3NTNm1razZUbGFkZlEwYjRRL2tVakxFdlR1RlBER0hYQklVNlFlbkVl?=
 =?utf-8?B?MGx3Y2pIZTh0SUV6YVQ1cm90c0JMWlc0aUtneDhNaW1KdG1vNXVJNFpxQ21I?=
 =?utf-8?B?a1QyV3lEMmMzTXQ3N3RyWTVTZ1dFeUN6ZldZaW5wNVZFSFlEMGlIS1lkb2VN?=
 =?utf-8?B?dVJ4UGV2enFkUkFkZTFKWmh2RGxtQ0pnRmErNFRFcmh0U2pBVEtrNFE2Q2tN?=
 =?utf-8?B?VFdJT3ZMVDhlVzNSb3p3eWQ2Rk03Ykw0dHJMeGNNWk9jaHpxd3NtQlNKc0xl?=
 =?utf-8?Q?In8Ztd21+psHpihaX3NJqxijyVcgZOnE4/RhZfF5HIVVU?=
X-MS-Exchange-AntiSpam-MessageData-1: p82VIXO+5hONBQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11c52d98-0271-4ec7-cc30-08df5697700c
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:27:33.2283 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +88jQpUf6vjjyHMuowhkhJxc8GbtdNhofIFnRAKD0uqqUgybIr54jpqHcsb9kgME7pd6nprjQRb+6yuq9f0MIQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5927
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 16:18:37 +0900, Eliot Courtney wrote:
> Once the r000 GSP_INIT command uses the NVKV encoder and decoder outside
> of KUnit tests, rustc before 1.97.0 warns without `CONFIG_KUNIT=y` that
> the `expect(dead_code)` at the top of encode.rs and decode.rs is
> unfulfilled:
> 
>     warning: this lint expectation is unfulfilled
>      --> drivers/gpu/nova-core/gsp/nvkv/encode.rs:4:45
> 
> [...]

Applied to drm-rust-next, thanks!

[1/1] gpu: nova-core: switch NVKV dead_code attributes from expect to allow
      commit: 34a06dc40a08a7e85cb1a4cb4325f197a43bc035
