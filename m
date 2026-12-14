Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3868C606A33E
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QLdiJFbQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A535510E110;
	Mon, 14 Dec 2026 08:28:21 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010025.outbound.protection.outlook.com [52.101.46.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AC9410E110;
 Mon, 14 Dec 2026 08:28:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kejUpUC+6oOxFDBOKT7wBjSTsbNdyCZjkj1U+Bl/xQRYX0nJmayZ++XeVsoY70h5GMHnhay0djVmECmZHFq6q5ix1ucUoIezGkx5pA1N/jAisp+YGDcLkeXOFDA8a7zICHGFkduncysPT4caDeBVq+9A+Tal5v52f7nNiKRmYWTbLEccxMtGT4w9BhzWwNixW/vJ0MOPo+a/s/9UigAJKO3FGOonPR9Lk2p9307AjKxmUBiMYLTdgkQJNHBFQ4nPgEgQ22osyKTHHHJDz+0JGgNYJhQerL88LGJj7NDidDfLC/TIIA+iI80YcGoHjevMQqGjvKRAvCZ58d2IrNjkkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TlNmR5NTX9wHZ828dX2ysA+vhVQvJ1XKltkkkagxFwM=;
 b=qWucfAplm2cJsffOKzosPs7aSGsqhDYGgP9rwF88GpdXk+wMDhS60KU75YULEB9yHu9+3Fc5UPlnNQMEhicyXvu3RSEGWdjXZnd5F1pMKco1a64MCcL0w4V9UmZvCLXsHdOYMh96CRrLnWs4uliLWJ3u/70W4JzrnVxwgwDM+BE8NbVF1McsP8E17xwRkZwMirX5zKJA4pE4vBvQcMCe4nFcP3kQhfaqvXx4srVkHbmouAt3erczzqE9xlATrOF3KJaVVQz5Danmz+0ihAiHUaBaWJNOeSCxJtSV5UeIqG4srpuNlptTek9hdCPxdbxfIZhXjuBprcrmVs3Tq7Q8DQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TlNmR5NTX9wHZ828dX2ysA+vhVQvJ1XKltkkkagxFwM=;
 b=QLdiJFbQu5hVweiie/AIp/nq/mM06P1WKNQ1eme0h4c6q01pMeP0VQui3T9MQ8+m9jCTIXeEbWbbGfcoW4zT94Zt0ZoHy/hXq7xy+vX1ZLGXeKRiPKl7JNgpMw29+jkiDGnTHJInSfcDxmIYyCyrR7sG98KpnqfjXE0ZnvgmndsuMAzP9WNxBPozq/OL2DzFs3hj/6i4P6B9im+Y1PIhROuemUbSBOfYn1+yecFiD2rBl4E9fIsxkOiGkC3jOjUGwyZAxFCsiTXomkFAoZ+a+B0ui9hUi403Va4QPYJEZEnfA4UfzWmvZELr6AlL+Gr55r25Aw6NFvuMrkyxn44OdQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB9122.namprd12.prod.outlook.com (2603:10b6:610:196::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 08:28:10 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 08:28:10 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 17:28:06 +0900
Message-Id: <DNKBAZPUHGQC.2QIF3XYGJHBO3@nvidia.com>
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng"
 <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "John Hubbard"
 <jhubbard@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Timur Tabi"
 <ttabi@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 13/17] gpu: nova-core: firmware: add r000 GSP bindings
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-13-0b869dcbefec@nvidia.com>
 <DNK2WD515VY3.33V7DGXMQPNLD@nvidia.com>
In-Reply-To: <DNK2WD515VY3.33V7DGXMQPNLD@nvidia.com>
X-ClientProxiedBy: TY4P301CA0078.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36f::16) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB9122:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a624292-abbf-4db1-2eaf-08df59bc2f9b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|10070799003|376014|7416014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|5023799004|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: y4DAMSDAkv3cT04+euhnjQRCGK9GX1RL46Cu8qJsUn3PqzdJpX0Sv6BaPszyieN2u7PxTNfF5T+Gg1yicTyIsbGBngR2HAx0BxqlZqOKW/6EPLRwLzk5Wd6qbusVUQwcp3GgtNXCaFKZ4WWZY08QdstY1wNtjGJgJZ2CzNJibQf7dwvoppTiANpSQE+goFSeZE4tcLBDN+EmoiR6oX5lYNB+Sv4gVALP0ZkzphxcHMhUiePKfU6jUV6FMuIUBAO+FNNX55DRrQlW0JVkYXnzcZdExqCOswrsi/6rssnvE6WgzW3oozbKK7RJPRn+s4fI4i7ouGexLhWcOoNzp/xv/W0Z/wBuJVBS9PTcI6xhwyUEde0/7W/pSfje+PWGPGNT/pkSWhBX0delTzHGmLSqUqRf6Sc1mBhgrNUbQJ9y06A4f5OtNe2kTdnUNIMMgHDaj68YtSrlQi++198EZnTIXOzkM8ZgTgr8LgtQln7E+EDB1BjK6CerxG9rqwoMpuUdBJX7SDCN4tU6zeplUGIEEV/x/4Yrz36XpvfsS8Z5vGW1d1SkG+XSsfZ+14RODrhulMsLeomzRSmLB98/0ok4K9+paC253L6SmonFzQUyJCSrjzMz/f2Cxk85p5AESZxdFtYTCSvemVgYjYCUEZooNnLvPOOlWJ0eewXxG2qAJmk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(10070799003)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(5023799004)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?REY0WlpoVkdtRDZ2MXFyelBWejB5SzNabFlnTTQzV2I0WXJHZjMxVW1GTVU5?=
 =?utf-8?B?L1RWR2VwSzBmNERrRnUyWGxEUjNnZllITnNwMlZJNXc2dFhmamJHR3NaTzJQ?=
 =?utf-8?B?VWJRVG82NjArT2RIU0tpWkJTYVFzQ1RjSEo1WkhvVUI3NTJGcTA3U1dqMTFX?=
 =?utf-8?B?ejRBdkJWMExsblM5T2dIK241bWk4dU1nTnI3UDBBcTE0ZFpFNmRtQ1d0NDZD?=
 =?utf-8?B?ZnF3eHVabEtFSVhkS2VwcUFSbGMyUTFmaWUzT2FNZTZOZWRVcWpEUERiV3FU?=
 =?utf-8?B?TVZRNmZva0hsbnVvYnBaQlNaaVYxMGZWKzUrNmlKOVRFUWgyN1VlQjFVV0s5?=
 =?utf-8?B?TzBOQkdZcFpJTnhWSUZXVjlZZnpXUng3NG1UMVBweTNLWWdKdklGWVppcnRZ?=
 =?utf-8?B?OFZrZzFKbjlPQlBEQlZDK2VsQTczRUJOcnhPVkoxZk9jY2Q4T0R4NlFNSG9m?=
 =?utf-8?B?YUNtaTB2RGd0SVRiV2ZjVGkvWVVJcjlHL0l1Z2JORlBqOW9oRG03cWE2czlZ?=
 =?utf-8?B?ZXpCb3c3UGJrNFRNcHQrYTN1TkszMkVhWFkyTlZaUzkyS1pZOHR4TVpLUWd3?=
 =?utf-8?B?TkxOdS9oZi93TjZ2Nm5wNEIwZDlIODFuN2h5dGJPQnVpcE1icFpBeFFYRWRJ?=
 =?utf-8?B?RXIrLzBxZG1ENFRhU09paG9QZDhxaEo4RTRJSnZ3Um91VVJmMGtTK0xHb2JR?=
 =?utf-8?B?VzJmNElQWENaTHpnNGNhV3Z4a1BQM0tZb2piNzZOWmFYeWJVZEFvMkwxQ2FD?=
 =?utf-8?B?d1l4ZTRMYngzcklzWmNDa0xpaXhGUXdWaHI2b3J1M01vYUJUSmM3eWg0V0VT?=
 =?utf-8?B?NWg3UVp3M1BaUEx3WXlrc2Q4RWswMlIrVFVXWTRyYVNRNlZ5S2MyZDdwRnhN?=
 =?utf-8?B?MGlRNCszMXJWY2lnTWZOS2pKYTJtUkdJcXFHQWFvcWNNcTJLSG9NcWJqNkE4?=
 =?utf-8?B?YnExNXFnOUdOQmFsV0N6MnM1elY0cEx2NnpxWXZyMURmb1BUa2ZTQXZzVDBt?=
 =?utf-8?B?d2svemJUTWQrMGRNN25aU01nRlVzM3JaQ0pReTNLZ2Y0bk1xUTc5cHNqL2ky?=
 =?utf-8?B?aEJVMERaR1pZc0p5dEpFcVh4ZmhlQ1E2QlJLemxRUTNwd3h3aXFQQ0VseUJM?=
 =?utf-8?B?azZOUHQ5cVBrUEVuWTRSVU5Ja2tTMmdlYnZ5Ujh5VWN1cWRWS2RHMWdOSGoy?=
 =?utf-8?B?UU10TFd3SDNaNDZzaGtUeEdCK3hEY013NTEvYUk5NmpZYktoQVJXaWtGSFF1?=
 =?utf-8?B?NWViM2FiMXV2eTVKaElNemVyMjE2QUZlcGR1TGw5NGU4eHhiSFVNVjZEa3Q3?=
 =?utf-8?B?VjJVQUpzOE9DbDlqVDJ1V0lBSUt5citaSi9uMHR5bll4NlJaNGtQTi94YXpy?=
 =?utf-8?B?UzVKYVBFQUJCM1FzQzVOby8wVnBZT2tGYVFoOCt4YzhSMGRWWXhEM281RzdF?=
 =?utf-8?B?cGpRa3FmWGd1N0tvRk1tNVpBR0JiNGgvYllpSm1FU24wOVQ5MnJHdVVTdUZW?=
 =?utf-8?B?OWpRYUFKVFZIQnJaVnRJYWtKdWVwK1hnMEhZd0JJYngrVWFGSDAyditGMUZp?=
 =?utf-8?B?aUR4QUgreklwVklYYmR1OElZL2dHREIxOUV1RnIxYW9GL2RHWERRNGlzRDE1?=
 =?utf-8?B?UGlPcjkzdjlWYVZKZHMvVDArTTFDUUNLYnJ1N0psd2Y2U0tYT3lBanJDem9q?=
 =?utf-8?B?RmVlcDRLRTZseHJMZzRyY3JBckxUL01xdC9UTVV4MWtjT2xudC84S2xlMEJE?=
 =?utf-8?B?RXlZaDQ1WUV0cHlxVDlhYnN6U0FYU1U1UEhRblBlZC9nWVRwWGdFbmtWWjVh?=
 =?utf-8?B?MlZuOFFSNnJISHJ6STlZNU5QRWdWR2lIaUdqY0t4SGJ1ZmFuaU53bTVRdUlV?=
 =?utf-8?B?ZlY4SEtva21iM0J5WDZXYyttYVcvVEYweXYrcGVzYlFzalE0S2lFRjkzM056?=
 =?utf-8?B?YVJDRDAwbXlnYXJJeTN6SXgxSUtyRW90VjhqNCtJaURpaDZWTEFGZkU2Z3dE?=
 =?utf-8?B?UUpYbnBxMXVNeUp4d0FNNXFldytXZGlrK2ZveW5mQVp0YWVySWRYdmhvdHdp?=
 =?utf-8?B?c0hndzF2MlZlSUR0Qm0wUWxvRVBPcGR6RGVrOXAzb0tTNVdhMjd4cEd0dDls?=
 =?utf-8?B?SnpLT3ozN3VjNFdxQ0t0Zlp1RHFMQ0xTNTE0VnB4aW5SdEsrZHB4WksreStj?=
 =?utf-8?B?UEpqbjBldDJIYVBrbUZxZmdvYTJ1UXMvUCtjdWxpZ2ZOdzZQamh6Zitpa0sx?=
 =?utf-8?B?QTF3ZnV2dEs3eWtsZS9EaVdlQlNwVXhwenZMSHViTGlCWGtNaURJenZhdita?=
 =?utf-8?B?SFNQZzhxcW9yM1Mrd1JxekhWRlgxQWloVmw5ZzY4dDI0VUpmUnJ4TXFoeXky?=
 =?utf-8?Q?JRbwBjSgLKlcLfBJLBBYDrVGKRG8AIh9O+OVz4FkOkzcC?=
X-MS-Exchange-AntiSpam-MessageData-1: T3/byNJGbqaqNA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a624292-abbf-4db1-2eaf-08df59bc2f9b
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:28:09.9268 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kXd7ddYM6mgQODt+yZ3YlaLrL3ejvVB76uwb6b2WE7Q2y51kaRC7AK9+dC6Vs5z0mIsV3fkxmj6lnlgU5B1VlQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9122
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 10:52 AM JST, Eliot Courtney wrote:
> On Fri Dec 11, 2026 at 3:09 PM JST, Alexandre Courbot wrote:
>> From: John Hubbard <jhubbard@nvidia.com>
>>
>> Add the generated r000 GSP firmware bindings required to switch the
>> driver from r570 to r000: heap parameters, RPC header and function/event
>> codes, WPR metadata, LibOS memory region arguments, msgq TX header, GSP
>> startup arguments and FMC boot parameters.
>>
>> Nothing uses these definitions until the switch to r000.
>>
>> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>> Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
>> ---
>
> Still r-b but it might be good to clarify in the commit message that
> Timur's upcoming series will delete some of these (or we should remember
> to delete). Because currently these are r615 specific and change in
> r620, which doesn't make sense for a stable binding.

The bindings (and r000 ABI) aren't stable until we have committed a
firmware binary in linux-firmware, so having them change at the current
stage is expected imho.
