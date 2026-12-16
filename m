Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA0F606A336
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=R0m+Sw45
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1623112423;
	Wed, 16 Dec 2026 01:49:40 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011061.outbound.protection.outlook.com [40.107.208.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB962112423
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:49:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LAvsLHA5n7TQMf87y/QdlWCEVU14/XBqKT+9cY4SotzS3K0Ufn4u6imEV4sDb6DSDfDlTMoBFz4mFt6ickVm0j+PoQlHF6Qj80tY6r7n26wevQPBQy7jfFhiYJ6L3qjCKlmg9TJoy70LnwuE/DDhIy3tVV//QbuEwPPYUY7bfgryTeW5j6whKJJCml6G1RrRqY+WgTDtFVUxiZJyQdqrZiNP3vG0h4cUsr/8JK7sda4LvTS8zd/kCbbF4pNKHZs1EAPY1YyIBxxXEr431hq5OTbHVasRn7coP8WE4iYbvWNz2wmwsRvHKGtmS3W8qqt56IxPhn+lwXw9Ci8kxnr+1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+58vEqY3DhTBmOOK/gvsISgIpfDsLP4ohaoi4Suxxqk=;
 b=JVCathImLMwajxaRYMa5ZBmqR6bWxHLnIgYElb9CS6h9sb2y1VUGKa8PSWXMQL0QH7Iteb0AS6oCOWTmAKWZexmWgA9GzWVXfuT8tUTD2+XA9k1oVkhgXOJVE1pGWOQVxRivfYgQUmrUaTlzz8owAmrvw8TK6ldPrQwvriFYrVbDfxwWqVoVkmVYhksV2g2kTkU1eTb6e1v1KF1xq05xfFOIs267X385sH7Za2H9M0NMUzGo59PTHDdaR6DeihXJLN+2+MkZsyxkoRQ1UqUo9oIRT+xGd+JBBKg18JisnP4glCaFpSWFzrD3tMY+HzUm+VY+7cl1u+BDGmLC0sIdpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+58vEqY3DhTBmOOK/gvsISgIpfDsLP4ohaoi4Suxxqk=;
 b=R0m+Sw45Zi83GVZwzhg/7M8Dl9HqrKLxeohbUTfXwmfXGmMI8l7E/R9WwwUcFGgHi/kTjut8pKNyY7buAVLyF0kFG1yjv+/RWaBzWjIdPaImkgcLeGvoryk4CDFKlzF+qV9uzq3fxkgk05PW2GVYTAJJj6Muxcoy1/HiPPkWma0EJHLmKrHiaSPCfRHAnqtDFGuITaTIAhdJFhOZCOzL9zAUOVJMJIiUjuHOu+ohE/uPkhe3syW5c1rtcYaXTezncDM3W0ttGAkJU0c0fJ+VL3xNsQdeJRM9eeJ9x4ELC6ajSR1bx4J7tNgn69Fbz4IGhMmDTgIWxGs94VoOZaBAwA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by BY5PR12MB4323.namprd12.prod.outlook.com (2603:10b6:a03:211::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 01:49:30 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 01:49:30 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 10:49:27 +0900
Message-Id: <DNLS2UDSXI5E.F52C8J455KF@nvidia.com>
Subject: Re: [PATCH] gpu: nova-core: resolve PCI resource index for all GPU
 BARs
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
References: <20261214-b4-r000-preqs-v1-1-0083b9985784@nvidia.com>
 <DNLAEA4WVGBP.1JS344S1R71BX@nvidia.com>
In-Reply-To: <DNLAEA4WVGBP.1JS344S1R71BX@nvidia.com>
X-ClientProxiedBy: TYCP301CA0024.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:381::14) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|BY5PR12MB4323:EE_
X-MS-Office365-Filtering-Correlation-Id: 93a313af-41fc-41b1-3e0d-08df5b16d316
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|18002099003|22082099003|10067099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: 8vrUuZcjKJdFDqsRd6zzaqkOCfuFYMimeNkDUqJOgrNReIPN9mkDy9I/HJNA/frzyZwo2zHqGwk5qn6lCmtXG0brSop+wbmSnvVFUmhMxVjO5JhGIb625NwEFxHeO9AyaVx17wWz1yIVLzpisKofUuqsFY332cstknyfhQ2gYpR4DH/dqz2jOIJgehVkmOr4uAqK/llVUx/lid3vla/JXra2ZEUvja4rfoe4NTD81CMOEo5sP27bBaZdphr4i/zqMFgslwy9LkUE9k9+5wtABSuuuLAtkWk78K30MBs7/IjwfnJjWPJg0Yy8f3jpCNaEOC4E2KnGd+7ucVYRAoOLspdhtCp+qVDn+3y9nl3lRd7K2MoSHQi9C0xkkw5AvBVT+Ufq6jHeVLLm31FrzB6B1tGglodnWmuRNvrbWmkhYOURiTGt1r9pi93Adfg5YnVmzee+0CbMr+kAmgDAWpHN1+lkpe+dXolA+QeZw67FXrOHW+tAXBgqImI0KCJkLcwNFcNmlA/C3c/zinWh4Ve2PUv70A7TDMoNbhIX8lTMAkBz4MmkkFD/GbH8WFH+KeI/mOF6B+NwfjEshCejOjNXb/Cr4pS7Qg7pGqpZEfMOhpGGn47xsCuGgNyFYq6CxlvmnNJzW+NwrFlwexV10IPXd57ubXaCYmqMLsVglEVb9sw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UjBmQnpBNUN2Q3NQQjlVVW9rUmYzay9DK2ZuN0xZSnUvTTI1eHNnTTlnTjg0?=
 =?utf-8?B?MEVJbDQ4V1R5TzRFeXBqSjQ5eWNZV1FrbkFzRm01eG5TY0REeTVaQndZOG91?=
 =?utf-8?B?Nk5xSHVUOU5VYU5HN1RWTGFjRWZQOGpGUkdYWi9DNVFrdGtnelc0RmVNZWIz?=
 =?utf-8?B?RGFQbTh3VCtqcWlacU5mUHRjMzh3cVRRLzFhMXJlR3lUbkJVVkh6ZHBpeGtz?=
 =?utf-8?B?RHpTRFhTV05Dc3JVMHVmTVJPeVd3MVI4bitmYVdnQnprN0s2bnhjbXJGeGZF?=
 =?utf-8?B?R1g0eEErWWI5Q3JWYzZzWHNHb2pkeU92N2VZeThCbVlsQWhCeDdrMzFMdGtI?=
 =?utf-8?B?Ry96Y0pvV2M2Y2VSd3V2Mm5jRzErRFVqMmZjQ0JkYjJRRmtHOXJ5c096ZDVv?=
 =?utf-8?B?T1pMdVhDRnFXMVJtaGl4V1lpb0lJZTNGWG5FR3JDVE9rVExnbjJoQ1V2R3hl?=
 =?utf-8?B?V09ocmVGQWllUllUbUpHNHhnbDJhY0hWUWRVLzQrOENyVzBEUjNTcFAwUmQy?=
 =?utf-8?B?SU1OcGltczJGUWo0ZTRrTjRUWkZQS0gvbkY0TmZOWE5Zcm5tTmZobVRWUmhq?=
 =?utf-8?B?NmFtWElZQWUyVnd4TVpaVDhZTW5Mb1owZGUvSDFCYXdqN1M2cGRRN3Rrc2cy?=
 =?utf-8?B?WFNBdFV6TXVhT2V6OElMT3AvKzlZSU1Kd2tBb21hZ2w4K2k3WjErcmdVelRB?=
 =?utf-8?B?ZXdzcGFDejI0TmFLZHp4cEw3ZXlPNUMvbTlSZ2QzeDZBZ0ZuYmpYK2JXZGcz?=
 =?utf-8?B?MWJTVWFHbFNLcVlyUE1qQS9NODVtYWRVb1k1Lzd0ckJQV1pyN1VOcWpKdHpl?=
 =?utf-8?B?aU9kRHgwNUlYbjBjdk1XT0w0OFovMGJLaWw0VG5tVGxhSDJpOUQ1TzdheWl1?=
 =?utf-8?B?U2pORnJIV0FEMUMxeWU1bEthY2RCRzBhTHJtTkFlU0ROcTlCM2FwL3JOWTMr?=
 =?utf-8?B?UUtBVnpYQzhYT2hHd0lLaFh4dHBibDUwN3pjaGZOR09nNGRvUWFCekF2REZE?=
 =?utf-8?B?VXh2TzR1M0EyWmxhUFJsWHJQTWlOc1NxR1VFOWNxK0E5TlNuS3pPVlo3b29E?=
 =?utf-8?B?MG9ZbzRTVnEvUWJXWEQ1eHRNKzNBUWFhZWtXYjZxdWlJdzlPckdEbmF4UlE5?=
 =?utf-8?B?Qk85MDFxZjNKaW45ZlB5eTlRSzYwSWlzbmREM2Q3VE1mb1lrcFVFdjcxMS9t?=
 =?utf-8?B?Zm0xMlRUbXJORVlWYnE5SCtna25FTU5MYUpVK3lIcEFuQ2xFUXJBSmJFZExZ?=
 =?utf-8?B?c0FJb1l1ZVpkYW5HZUQxREppNlYzMTd5MExvekN0bFh4bXVWZGpOZ1FxNXpn?=
 =?utf-8?B?dlZMR25qK0ZXdlJiaTJpN3ZMaEk2UXpoVHpGOE03UDNnMmZ4NVZqVGJCbmFE?=
 =?utf-8?B?UlQ4eXpDT0twTWZaYUFHem53eEl3NTFOQll1d0FudE1Xd2JudVplUnE0VmlE?=
 =?utf-8?B?bGRRdkY1RVAweVJnYStmUnEzaFRqU2dlczFXREc4bmV4Q1k5Tk90dHNuaTV1?=
 =?utf-8?B?ditGd2lJV2hxQ294VTNTZVFSYlo4Z0dTck5pY21VaCtweUpzNnJja1k5ZFlx?=
 =?utf-8?B?ZlRmaEsvQm1ON3I4RzVRODN0aGpYRkRocnVZYmVPVmJQSDZQdE5LMUdIR25a?=
 =?utf-8?B?YmU0cWYrS2pSMTEzZ013YVJzYzBjUnEzUHI3M2VhVU1MNzBLM3VhdGJkdUdM?=
 =?utf-8?B?b0R4eGpzSmhBR3hkMVlscTY3SlJJRGczbjI3WUpjbzhqVG8zYVhhSjg1c29C?=
 =?utf-8?B?akpWY2hOV1hNTmQ2UTFieHMwaXBya05taDZ5SkpkdWU4TEtPMk5haXEzRDRZ?=
 =?utf-8?B?Umk3Nlh4SWZDN3c3ZmFJUUFsWVlQeERFUjkxMEh2U2hLRzhKOU9jYjBpbDE5?=
 =?utf-8?B?WEtLa1Z6RDI2WkpYOW9GQ2hSUkVVVFdTcUN2dFh3UXY4WEYvWHowOHFaL203?=
 =?utf-8?B?YWQvcElzK2RUSEt6NUt4dzhadXMrUlFLQVl6R3dETDFqVlE5TFFVUWVZS1Rw?=
 =?utf-8?B?V1A0TzlCcE9sdlQ0eXFPanIyVHJQWENFUnc2R2h3OU9ydFB5L2p5Q21yQi9B?=
 =?utf-8?B?bTIrTWtJdXRaS04xMk1zaUFpaklOMGVGbXNuZ3FmTldBaUVEYXZ5b3VzL0hJ?=
 =?utf-8?B?bk9JOFNaaUJONXIvQmUzdTFiVEdQQzdNRjNEOXk2Mmt0R3o0cEVBbEJYemUv?=
 =?utf-8?B?Zk5oVm4xWjBIOTljMDI0K2NuQk8zNTdRalUrWVNRS3hOai9hRnpCZ05HQll1?=
 =?utf-8?B?KzVNVHVXNWFCZnJWYkppelhRVzdod0d5bVkrZHNzU2d0TkI3YjB4RkFpKzJM?=
 =?utf-8?B?eWxXR0dsNzBQQVR3OHdhT3oyZVl0UkUrMENvWlhYRG5FN2Y5SHBtVzBsb29u?=
 =?utf-8?Q?Ob4amgw+9ReLdBBtgpmY36Pa/zd9MoWqaEVXF3QN5ihkH?=
X-MS-Exchange-AntiSpam-MessageData-1: IUpeD/beZnqqxQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93a313af-41fc-41b1-3e0d-08df5b16d316
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 01:49:30.0649 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YnYdPwGxQaffHcSAZ1AV7TpRbrnJqzAXNNYFEP1OWJF1fYXxmvKK9yoA916555Gt7ybHr+2Jtlcuk4vKI8+zdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4323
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 15, 2026 at 8:58 PM JST, Alexandre Courbot wrote:
> On Mon Dec 14, 2026 at 9:09 PM JST, Eliot Courtney wrote:
> <...>
>> diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova=
-core/gsp/fw/commands.rs
>> index 7938ad45e39f..af1a03a893ab 100644
>> --- a/drivers/gpu/nova-core/gsp/fw/commands.rs
>> +++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
>> @@ -17,6 +17,7 @@
>>  };
>> =20
>>  use crate::{
>> +    driver::GpuBar,
>>      gpu::Chipset,
>>      gsp::{
>>          commands::GspStaticInfo,
>> @@ -88,9 +89,9 @@ pub(crate) fn init<'a>(
>>              .pci_config_mirror_range()
>>              .map_or((0, 0), |range| (range.start, range.end - range.sta=
rt));
>>          let init_inner =3D try_init!(InnerGspSystemInfo {
>> -            gpuPhysAddr: dev.resource_start(0)?,
>> -            gpuPhysFbAddr: dev.resource_start(1)?,
>> -            gpuPhysInstAddr: dev.resource_start(3)?,
>> +            gpuPhysAddr: dev.resource_start(GpuBar::Bar0.resource_index=
(dev)?)?,
>> +            gpuPhysFbAddr: dev.resource_start(GpuBar::Bar1.resource_ind=
ex(dev)?)?,
>> +            gpuPhysInstAddr: dev.resource_start(GpuBar::Bar2.resource_i=
ndex(dev)?)?,
>
> In the end we are still calling `resource_start` with an index; as
> discussed on the other thread can this be implemented as an iterator?

If we keep this Nova-local as Danilo suggested having it as an iterator
is less critical. I'll integrate this patch into the next r000 switch
revision since we do want to have the correct indices. Only thing I'll
amend is making it use a u32 representation to get rid of the match in
`resource_index`.
