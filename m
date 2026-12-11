Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47496606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 05:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NTVw18Zf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3ACE10E2E8;
	Fri, 11 Dec 2026 04:59:54 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013012.outbound.protection.outlook.com
 [40.93.201.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E8AC10E24B
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 04:59:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s5fK3j7xBG7OYnTvj4jy9F9Fanx8L9k+dS47JxIUtbz97aEa8NGctNCBY11Kc4jPvpsgaXu4+advberH7pKMWXvHHhZnicGixb03vpRfLzTr4CE1GYdNPnjVVAvsR4vVRRBA0V1uMM0EsWV5YgZy77eS/h/k318RomGtZTKHKEt51jXZYALC5/6iryEChRv8gw4O17uLS6Ruqsr8JxFuSKLPQ0FaCZ2So/OV8V9ETSLwTkxcdNfeQGlEgXQdP0si09j8PUoG/OVwAXaH/4zV0gtWQhO4C/Ra9RIN+mVlITWkEodGV/I605b//bxPS3qnx77Yf0hWY3n8CMkRoIj4KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HjvWR9QOQE8qPzS1VfHTCAOFfBhJXE75IeDwxjGkD9s=;
 b=tGfhGwPKftBAPhqK+pAOFdpL2ZNlvXK07sNff00Z8FRwf9+RuWf2FAmKJ4FvPELtgNJFe46gjPYkbcbf/BJG62DWj1zIeMIVeLXIwPBWlsi2KXnSmYy01kYIlZH3PM8J0siRbMC4+D957NUq/qBvBPBGlK/r+RjEUElvXrgwAgJiWf85UzUKbucpH+Glcs1gSxYO5CsPQ1aiYSrJyuzLGIH4+qqNtBaAikHE3Rive4dNFDXhUJh6nwFbIWJL1upWEfQrzpGVVOQKXycZ2Qdr5JurIciZzD9fScDnavDDNs7pOP7UzoSyP0f3d6OvVEBoZa8Cyw/T9Zbb9ZldTz1Q0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HjvWR9QOQE8qPzS1VfHTCAOFfBhJXE75IeDwxjGkD9s=;
 b=NTVw18ZfKdhN6Lo6LLpdqVfnSrMPELDFXPYR5TVRBFCZTgGnqfM6fVRHj9w3sJgY+ilPjRy0NB5Rnt5XKVFzi61OXPFQRbrDg+XrJ3GGkvslrJDYmnTSuAYD4o9pN6PNMdkLiy+5b+ZurUeOqCgeCIuflbu3TEyKT7wbRQMTIJT1Uab+8dUxbwsxBtlUfUwWDkN7BjJGpYoacQ1j0qwM+1oSMf3owaeLNBSX5WjzDJ8s8G0RhtIAXQgO8Att9EZ42LCfT6GmKzP1AqhBJrxEaWH24rsF3nBKg18kxLnaVsgFluwzS1Fi7P5Mq7dYVQ8Lsmkk+lz8sUPl8hdH0RKlxg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by CH3PR12MB8483.namprd12.prod.outlook.com (2603:10b6:610:15c::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 04:59:42 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 04:59:42 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Eliot Courtney <ecourtney@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Timur Tabi <ttabi@nvidia.com>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261207-gb-pci-v1-1-c7b7a8891002@nvidia.com>
References: <20261207-gb-pci-v1-1-c7b7a8891002@nvidia.com>
Subject: Re: [PATCH] gpu: nova-core: gpu: return None for GB10x PCI config
 mirror range
Message-Id: <179696516372.1448507.11253274899797985234.b4-ty@b4>
Date: Fri, 11 Dec 2026 13:59:23 +0900
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TYCP301CA0033.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:380::17) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|CH3PR12MB8483:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c31c001-6205-4eee-761d-08df57439153
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|23010399003|376014|366016|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: NMTgh1DCtveZZ9WYHAYK372QXuhvBTmQiLLVNJwPDb4A+tCEAy7k9GT72bp3Y8B8GhtO2pGk6mHmMSWc2r7G4M8GlYi3CCE1Fr6r0rGVFqM3qYxoZ2yXqbyu8Der8ihNb2xkXkXTtnpMUzGSbk6s/LmW/X2Y06i2xgZ5dBZMAAomtxa7trF31ttC71dkfAZgoJsQmHkjyovFEOQFszVrcmmPbVw2zugc/GhFMl2ivBPZA9sQsP7kqa0u/nNvm25KL7nQ0dUdgPlT8/KAIQqU+Iu9SWUt/GoMs/e9r3sxosTxL+MVHwOH4mm7/3sJWKU8L9uQ7nllAFSbJ896v9OfI0K7EMr6h/ZCBO/n89tGRsGjURg82TiyZuWNAsbiXU2SW8Tm92Sa83lhmpp5MV7YHXKWVodNUdV9z7wQZC0+BtKa93G6oDaS6dyugy8b3lRXzeIX1GARjACA0TtaiVQLKulrAoaXL0cpBGIf4xo8yRIlHxW3p1EqxfCmMI5Uz0kxmy9n3nN9D/qZ8dvuHnRfzI+frhunYtNmm196ovOHSNsvG1anJCgWNlBpUAf/Wscq/isoNLDycT07qoq0E+wGATUgv7mJaIblUhTGd6DwHHmpcXASgh0goaVcyawTjtGgRTWAAMCUDgvI8H76YXrdOEf92bTbGddMxE190XhV8b0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(23010399003)(376014)(366016)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SjJxbnZ1MUFjYzg5c3EwM1RhanZ1bVBYOE1acDdTSEEraWZjdGdGWWhGYnJz?=
 =?utf-8?B?dGVZZHdjVWlva1pYa3VPUENMNVluTittN3oxOHl4TGlSTzMvRUhEWncxZWZ1?=
 =?utf-8?B?Yk1ONWFWc29wdUZQS3FrUmpneUxoSGxOR1p5TFpxOWtQcEdFaFowalZkZHdl?=
 =?utf-8?B?MGIrMldoQksyMm85ZzhSMVNpWlh2dFpXMjBPY2YrTVIwZGpjdGE1dHEwUE4y?=
 =?utf-8?B?OTdtcVBDWGxjcWRGVVh5OGx2RzNqRUpubUlaTlFVVGFnaFI5anJkd3gvQy9V?=
 =?utf-8?B?dUg1c1MyejVPRXhXSmUrUDdWckdsbmFOMFA2em5xSGszSWE0eHhJNGhMVUFP?=
 =?utf-8?B?V003bnRxM1dwMFE1bEd3MGRvU3B4WU5mT2hwUE56WU05TU5oNXBDTkpLdUxK?=
 =?utf-8?B?bEJtd1BuSi9GWnBUYTZRRytDY0Q4ZFZLV3lROUxXK2JUM0JzcEF0aGFVdDlh?=
 =?utf-8?B?SUU3dGRySDVtWUVWUmh6L0dMcVBBcGFaK290QUpYYnJLSjMxKy9mM1pKVkVG?=
 =?utf-8?B?R2JxcUdnVDdjUWdHT1hla1Vqd2lsMDMvQVZQdUtad0xneWMrUkhiNCtHTkNL?=
 =?utf-8?B?ZjVTY0R3UnIvb3VsTjVaYjl6dTJEWlVtaHdZdkxRcHVjR1JRc0NBak9PTUI3?=
 =?utf-8?B?S1lqUjFSTmRQa0RXSTFLZ005dlNQemVNUllJQ3J0NlgzRTBUU0E4eXZJeS9u?=
 =?utf-8?B?WlQ4RjdzN0lBMWtiNzJ0WUNrakxqMERlQU9RZTlBV05XR3ljc2F4ZU1oYXJU?=
 =?utf-8?B?ZDc4Z2E3LytFTnlkemFZRjd6Mjk4WWtyc1JuZ1lzclJZZTY4RmJzZlNBTzU2?=
 =?utf-8?B?Y3o1VXBteE55NXVOeW5EL0JtbHdQUWg0M1hMNXprSVdHVktYdmtTWjUyTmR6?=
 =?utf-8?B?OFJGSXZzb3VYaFk0SFVsaWhWQUgvQW9KR1JXS0E4Wit2c2VCUStpNUhvS283?=
 =?utf-8?B?UVQrbldGa1dhZHdiN015RUdMUXV0aDcwcFJjb0dnaWwzaTU1UEJjY1VMMzRD?=
 =?utf-8?B?WGloRVRkYkZtekViQ3JDTFMyY1dUa0Z3eElyZTNXTkUzM2xsS3JHUDN5WHdG?=
 =?utf-8?B?aHQvN3AvbzN6SWxueDJ4QWNWYnhJaXMzMDdaZ2R5TzhsTGEyQ1c3a3I4QTZH?=
 =?utf-8?B?eWJUZlpzazBJVmUxa0tmTkZtNkdVYjZ1UGx1OEZwT1N0Q3drUW80UmFHY3dH?=
 =?utf-8?B?cVNMZ1Fxd0ltQWY0TXl0QTRhWEF0M1JxOG5PbUlnQnlkaU1lUit1dHNiNFR0?=
 =?utf-8?B?M2owTW9PYU4rWVBNQ1pWa296UUtCSVk2VDhCK1RNd1pKNmNEbStodnYwNEFI?=
 =?utf-8?B?cytnZHFpWUlGZVBBVjJoUWhIcW82YU9aNEYyR1ljMjdFaDJ2WGxiM3llbFRM?=
 =?utf-8?B?TFVveG1sTFFlK05GVENiOXlQZXJ0QXNvdTYrbXJRaEQ5NXJwWlFzdVlMaGRL?=
 =?utf-8?B?eWtpd0p2SmFsT25kZzNKWTBINGdyMVQ1TGQwTWJpMWNXa2RoYXNFQks3eHRq?=
 =?utf-8?B?ZDRjbzlQTVA0ZjFKRnllTCtFQTU2Z0djbTkzTnBjL08rQzdMRWk0RHFQVGRm?=
 =?utf-8?B?ZkpMdEdlaGhuL1RGZU5vYlRyRlh1Si9mazY5V0hOKzR4ckkxZys2UGJrRjRU?=
 =?utf-8?B?blRYdEU4bGJEZVJET0pxTmpxU2pZWDNpMWFHb3c3UzNmdVlGck9IR0RaOGRr?=
 =?utf-8?B?MXkzb0ZGV2hlblkyNFlXT2MvdllRcHM3QnFuVmRsNEM0TlNGSW13R05TVXBG?=
 =?utf-8?B?ZEFJTWFUNWwrZGVEVGR2K00rQ1QrSlEvZGxjeFBVZVdFbkx2bXA5MjJZRXBi?=
 =?utf-8?B?U2JtMGJsWFdmalFhZ1cwc3loWnM3RkJiZVpxNGdvL3Z3Ly8rWWtJUC9KS01w?=
 =?utf-8?B?c1NHbEhTbHR2YUV3MmI0K3BWLzRLRHphM0d0czJCSGFrZ1VOc29XR0ttOVMr?=
 =?utf-8?B?TUJva3drNjh3R3R0WVUwZTBLN002M2pEcFVpZHJWTjRwa2Z2Z04yeGFXVnM3?=
 =?utf-8?B?Z2FVUmw5T3dYM1VHMEZpdkFvbnFXSHJGR014a282ckNWWGx6YVVsM28wZjlm?=
 =?utf-8?B?dW9QU2dEZXA5L2RmcGRiTVpTekdNWlMyTTNuY1loUE40bHBiaUdEREtMeFhI?=
 =?utf-8?B?OFN5WDBnSWJQbVZyVElJLzlHZlZLUW9TMVR6amVrY2VVcHZtN1VYZXRhZG53?=
 =?utf-8?B?RFNnNml3cWdmZjY0QjVkSE9wZ0p3aUlyUVZFMkRUOEcvUTF4cmYzQlplZVZU?=
 =?utf-8?B?eW5FZExDYTdXRldFaFJ0TGdROXA1bVE2c3N2Zy82c0IyYmUyVXc0SXZRRWxo?=
 =?utf-8?B?cFAxN0N0ejFLdFJ6L0pVS3loL0hSRjcyaWdZeUJ5UWVSQVVpZkVtcUxTVXpY?=
 =?utf-8?Q?lVcHm3zvgR3tXnJ3+1Kr/C88ko43A4h7P9b4KNqFJDRB6?=
X-MS-Exchange-AntiSpam-MessageData-1: Sd72/1ExM9btrQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c31c001-6205-4eee-761d-08df57439153
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 04:59:42.3736 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eIOfI+FS/u5Mx+o/0lbtfn0s0cLwY/8CenyNbIpsjKgb8fYgK4d1NjC9wKQuiWlxmiXl7q8gotYYH3U00No6tQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8483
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

On Mon, 07 Dec 2026 22:38:33 +0900, Eliot Courtney wrote:
> GB10x do not use the PCI config mirror range. So, make
> `pci_config_mirror_range()` return `Option<Range<u32>>`, add a `gb100`
> GPU HAL returning `None`, and map that to a 0 base and size.

Applied to drm-rust-next, thanks!

[1/1] gpu: nova-core: gpu: return None for GB10x PCI config mirror range
      commit: b398a942e2c825c9e2e0053278ba9a98c8bb4779
