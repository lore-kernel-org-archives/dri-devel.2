Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E64606A69C
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WLIog+4B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0DCD10E5C2;
	Wed, 16 Dec 2026 01:09:39 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010070.outbound.protection.outlook.com [52.101.201.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3240D10E5C2;
 Wed, 16 Dec 2026 01:09:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oiHpcYT/TfHk81v/r5N4kNodkBMzdl8zyHGZXB50I7pRm4bqvX1ROHk2QtdXkvPVdij0zLyFZsxd061rKzuh69gHV2ruuXtHva+KXybD4No0L7hvoBVDN6VXbZt/whdbDXsuisN6Q4u9u7hzhas5Dm5Kf0DFqXDPOx7+wk02knTF5BP/hBy6eqt/WEgv+f3sED7VRp7thyp8+TDhgXhK4za8AdY3dY+Dx/7tQQEZ6qHU4S89sUtHVuKgOmSyfD4fYFbTVfhsSfZLIc/poNWof8lnGASSYjLfe02/Outo8xJTENbc3/IUjOEQidKjK+JfqDapnOLFKF/AeByDBcH8nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FkendJ7HmZBobdzIbOauIoWMhLdADxTnNOIsFDByXaM=;
 b=G/iyAAxwZ2mG31pZ1Wb2zHfzsEaB7w/XWDVFTbhv+n/Qr5556J09KYM/n6XuC3LfzSm/5cZjcS4DVBwROVRf7KLopNwW5wLSAsl6nmibomajim8qRoYisXYUEVhgirDqWIB11WljFYdSrp8TDzfcC/rU8V/I4dqacK17Q0/vEei4hQk+1RwXkS3Gq3nGloRhOI1lq1ed0VHrL2ZNIvb7zTdk/lyo2DdtNCup2f6sCEWmCPjPhv6OjFtlenWTVYZAlFxs0UVxnWQoTHZ0tfwkwmT5qaPH4i9BtLpS4u4I1HnZyM+CI/9KfVczrBhlnfUfjmXjL8BShnEKHh2VLV+fhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FkendJ7HmZBobdzIbOauIoWMhLdADxTnNOIsFDByXaM=;
 b=WLIog+4BrC55R7vKJ4IIRuYkA57vj02eaAKsHtg6/VAuUC7girZxXDwykGhtwjCzFRDvThJVePoaRbU4RDc892JTEruOqET978IwPI/BhN11W+nNEOHJN4D0E6zoFBVLNG9K6QZFIFq1ym2RACJcGvvM+fIGTTX7ul5BF6M2AjlX8d2m1cm/g1F5iFNVy+T9uzZikRwBEVfXQ9Baf99iFTW899kZEO7klgWIBQ9+bTIk6gUImp8GHew40mlAB4Xt9ktmSt3P4IKk2IIy+7T5F20CMQS/J8mc1tnan92OL0XBEAtJZnCMiUFpF1lkZo8g/0bhZ7CwQQVm4cMdjV0cgg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by SJ5PPF7B9E98CB6.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::99a) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 01:09:25 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 01:09:25 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 10:09:20 +0900
Message-Id: <DNLR84U9RX2Q.10JASOCM7BDE7@nvidia.com>
Subject: Re: [PATCH v2 11/17] gpu: nova-core: gsp: drain the message queue
 while waiting for GSP suspend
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
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-11-0b869dcbefec@nvidia.com>
 <DNK2ANIN92U1.26G27741V59JV@nvidia.com>
In-Reply-To: <DNK2ANIN92U1.26G27741V59JV@nvidia.com>
X-ClientProxiedBy: TYCP286CA0161.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:383::6) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|SJ5PPF7B9E98CB6:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b66ed49-1b52-4174-2edb-08df5b11397f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|23010399003|1800799024|366016|7416014|4143699003|5023799004|56012099006|11063799006|261009223027099003|3023799007|18002099003|22082099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|261021123027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: a0pILHbwAk9ZthMwrN67hggCKFePMHk8Y9Bkcy1EcbzfSd3wF+aiQCE0uHI2KjFmPS3mUE65Wyka2lv/t+i11dSvXoav/FXBhZZMmFBRWJqLOnHm8zng0SUAvL0926ou1TTp811HhdcedtLjLCmKyCh6ne0YKRDbV1lWsOHRndYWAl1p9AIbVNPZNDEale3cvxADqnVOUnWYViVVoA4mwDXKZkKoP87ZNoKk2qHNyzfj2SqgyH3prU03TkZoHbx7iDRiaYdXKkEdDntMpoIkunHnCFrnu406+SvrnwRkM9ZodcbCL8PSIybTwEvrlFpTNHnaQw7rLCqqd+kgqMiyUzPde0fPmaEhBTaYeMiX9ggCVh1IIVJVDC+pM7TBPkKkNXTfNqM31hrjQXz2Op0IM9bKe27UyvpBeZqZx7RiBD0SEzMCdMaJjYN9emlTOP+HrJucABa1anekCaYTA65DcQ0wNpXhPUOkS/aU2msWahD+FWeC5ny+0Kcy8xIiBkk8gb5/Z2l4hxXNiqbIvJeAC1w6omqKh1CMRsv82Di58BBrlEGDpYNuHQD0NCnSFguaOpZ8f/ZJFcBJYcWBCzqJ946iUxeOCKHy+vhyx6EY2PTBQptSBBKN7krQQvzHsiT0cfSGLZ3c5TFTQ+NJmXb3NlaNZHBA6v5sBoYR/Cy6+hA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(23010399003)(1800799024)(366016)(7416014)(4143699003)(5023799004)(56012099006)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OUhudmc4Q3pTQmo4QU9LaXNGNmxyTUxuSnA2cUViRi96aTNLSGN1UHZkOGR2?=
 =?utf-8?B?ajIrZXFBOWxJdVd2OG1Ed2Ficm9wOFZZZ3VOS1h5Q0djM2FYaVE1ZFBXR09T?=
 =?utf-8?B?dEZzdzk3ckxBMlMvTlFoVUV5RHZTYmdnMlgyYUxTQkttb1hoaTI4WE40Rmcw?=
 =?utf-8?B?WnZiS2d6VEVWRm1CUm5CUUI3WmpPYlZmUzdudGpQSFRQaVo0Ui83eTc1WHl4?=
 =?utf-8?B?M2dKRERvQzR0NjAzUmcyamUrbzZaQVZoN2kyMHBUVWdmR0dvbXd4bmd1YmpT?=
 =?utf-8?B?aVowTDZsN2hJb0grQ0JZVXdQbFBNT3lUZTd3NlhrTkZ3U2YzZWNiak5mMS9G?=
 =?utf-8?B?NnMra0ZTTnJ0S3Y0c1o5VlM2ajRkV0xjRkllcDNEYU9XS21ZSWFva0hoeFdx?=
 =?utf-8?B?Z3loT3Uvd2VhNWN1S3RSSE01TUZPSjNrOURsM2ZRWnZrN1gweXFqWFdpcG5O?=
 =?utf-8?B?QlFhK25iUmcwTjh1bSs2T2IybWJ5OUR3L2xkcE1Rc0U5S04rTzBqc1NPSlBC?=
 =?utf-8?B?T0ZGNUEwbjU1dmxaV3hjdjJmejNZWmNQdnBqRUdxODBWUm43TGEreXR0Zitm?=
 =?utf-8?B?UVg4QlRZM2dXWXkwRTcveTRtUzFvVUU3REFjemcwMjh0enc5YVRnNW5DelFO?=
 =?utf-8?B?cDJ1WVhVMGwxNkVXNWg5ak52Vmh2S3lGZU9mWi9tSCtMMjZ1VjBEMWVPb0Vq?=
 =?utf-8?B?S3gwOFlJckdjWHJwZ1pzN2dZQVU3MHFod3I4MTJSM3lsRVFQQlhJa3cyUmZx?=
 =?utf-8?B?SzdxbElyQVR4R09jV1pxS0VPMFo3NFpidUwvbVRMV0xaRjk0eUl4Y2pJTWQy?=
 =?utf-8?B?R2RVa2tEUTV2TUdKYkhFWFdTdGNpeVBkY2ZXdUV0OFI2VTRXanBkZi9YSnpo?=
 =?utf-8?B?dk5WUXFVSERzMEU0b3c4UmxHVERLTHhmQlR3TUk3TFVzdEVQSnFKMGhyS2w3?=
 =?utf-8?B?Zkcvb1MrblUyWVE2WU5uSERvQU9OVGlWQzloK0tOQ1c1N3plYWprc0JYc2hn?=
 =?utf-8?B?Nmx1emxkVGZDd1JISXFqR1lXcTI5MWFNN21qY0ZJUk1hSkx3d3NibldRWnpN?=
 =?utf-8?B?bzdkV0hOSTZZNitVZTI4ZjBsVS9aOTJvcno3c2xTUi9KQlJlODBBY0pVT0pE?=
 =?utf-8?B?Q3Z5SXkxWThJZVhMNHBXY2EwUStDYTQ1bTJlZWJTTHdEMUpRTTRtNkhwT0V2?=
 =?utf-8?B?aDFBTDc4bkFRclU0TlhldXdwbUxBWGhOcXlXdmhITUhCbEgvZ013MURtU1dm?=
 =?utf-8?B?QUZveGhKSjNDb2RCVnpCeXVTZSszRzdQZHY2KzBTYTU2aHVIZmdSdHhyUnJr?=
 =?utf-8?B?SHdWY0lEQkU2M3VwWTlTVGFpcE4veTVSdTN0cHFaR2gwTUUwT1pTMWhyeWxF?=
 =?utf-8?B?ZGErTXQyblN1OGdkcHlKV0tOamNpcE8rNmd1amVMcU9RYUZCMzNYRm5MR1NO?=
 =?utf-8?B?bVk1WmVZNWdaelk2ZFMvRTd5cXNVNHMyR2JNeHJ4cGc5MDJLcXVWUUl6TW1T?=
 =?utf-8?B?ZW9BTjFlZGVHZytnZFljV1ZCOXB0dlFMVmJ3Vmd4WWU3OFVjc2x2RTB4cHNF?=
 =?utf-8?B?VVU2K1htY29uU0sxbktNbjN0SnFONC9tTnhHajRQbEJPd1JnVUkrTTIwOWVO?=
 =?utf-8?B?Z3grS3AxYXlWQ3hHWWhKeWJKeStXUE91NXVwWW9Rb3dKTCtoV0VXZUZ1bTB6?=
 =?utf-8?B?RVNXZVZnZHRLYXhyTzNCY3Q4NzZoNzhjcnZIOVJLNk05STkxdUhGMnB0UHBT?=
 =?utf-8?B?RlFmTDhIMU82ZHFVaEx1SkpSKzZnSXZhZmtxUW80bjdMdVZ3NU1LaVM5Z2pG?=
 =?utf-8?B?NkJ0WTNDT2VveU1CMFh5d1Z1YXZtcG5mTjBHVm5PVmhKUTNyc1A2Szd0VWlJ?=
 =?utf-8?B?RXNPUmRzV2xWYWJKTy9sdWVmc2gzcTd2L2dNTUliN3JXdk15ZS9meXNIS2hr?=
 =?utf-8?B?cFhQWEFqSXFKTDV2dzJDeVY3N2pQUWNDSW5pWDM4TU55a3BHT01JZnlQdFdJ?=
 =?utf-8?B?eVhseW9HV21ORkhvYzF4UjVXSzdDSGZCb21LcGl3WFhUV2NFTHAyNzl4TDlk?=
 =?utf-8?B?TnpaSTZQMENOVU9kWlh1K3FWN3JwaHJXS1YwUUdnQzd3dHlyMW5LTFR4dVFm?=
 =?utf-8?B?eitPL05FZWkzQzMrNEVtdHk5Nm5ReDU5eWF2VlhKemI2M01IZVFtZStObWE1?=
 =?utf-8?B?NFM5K0JwSjBQUCtJTXE0WDEwSkpjVk5OZVJkTXFnbXJ1bjRycjJ0TUtld3Ri?=
 =?utf-8?B?MHVWQ21icUJIdlA5SU1ZYUFDTGM1NFpnMEp2aXVYNFVkNXNZamRPNXRKUjc1?=
 =?utf-8?B?aVdWU3BaOGRYWTFXWGpDMS92MGtzcGdLaUxRaVg4a0J4VFpma1VJbW12ck4v?=
 =?utf-8?Q?jEgqmTwnCEUtnTapvTp6ipnw0Sg/wKKLtwUYXTHXZaiUK?=
X-MS-Exchange-AntiSpam-MessageData-1: pDNwthZbVfKS8Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b66ed49-1b52-4174-2edb-08df5b11397f
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 01:09:25.2687 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8fal2jrcos48ssDa6Lw1swar7xBhtpJV+lFhyVPiaJunMbIkKzIe6oF5+uHJtEoDEndMKZ1C76zL02rlatXGMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF7B9E98CB6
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 10:24 AM JST, Eliot Courtney wrote:
> On Fri Dec 11, 2026 at 3:09 PM JST, Alexandre Courbot wrote:
>> From: John Hubbard <jhubbard@nvidia.com>
>>
>> Unlike r570's UnloadingGuestDriver RPC, which GSP-RM answers only once
>> it is ready to suspend, r000's GSP_SUSPEND command has no reply, and
>> GSP-RM posts messages while tearing down. Because the GSP event
>> interrupt is already unregistered before unload(), nothing drains the
>> queue during the wait for the RISC-V core to suspend.
>>
>> Drain the message queue on each poll iteration of shutdown_gsp(). On
>> r570, drain() returns immediately when no message is pending and
>> consumes any trailing events posted after the UnloadingGuestDriver
>> reply.
>>
>> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>> ---
>>  drivers/gpu/nova-core/gsp/boot.rs | 23 +++++++++++++++++++++--
>>  1 file changed, 21 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/g=
sp/boot.rs
>> index 2904f1ac7459..e19733e49049 100644
>> --- a/drivers/gpu/nova-core/gsp/boot.rs
>> +++ b/drivers/gpu/nova-core/gsp/boot.rs
>> @@ -106,8 +106,27 @@ fn shutdown_gsp(
>>          // Command to shut the GSP down.
>>          cmdq.send_rpc_command(commands::rpc::UnloadingGuestDriver::new(=
mode))?;
>> =20
>> -        // Wait until GSP signals it is suspended.
>> -        gsp_falcon.wait_for_processor_suspend()
>> +        // Remains `true` as long as `cmdq.drain()` succeeds.
>> +        let mut drain_ok =3D true;
>> +
>> +        // Wait until GSP signals it is suspended. GSP-RM posts message=
s while it suspends, and the
>> +        // GSP event interrupt is already freed, so this poll drains th=
em.
>> +        read_poll_timeout(
>> +            || {
>> +                // Check `is_processor_suspended()` before draining to =
keep waiting for suspend even
>> +                // if draining fails on a malformed message.
>> +                let suspended =3D gsp_falcon.is_processor_suspended();
>> +                if drain_ok && cmdq.drain().is_err() {
>> +                    drain_ok =3D false;
>> +                }
>
> What about storing the first error here instead of just a boolean?
> Then we can return the first error that occurred, like
>
> let mut drain_result =3D Ok(());
>
> // inside read poll timeout
> if drain_result.is_ok() {
>   drain_result =3D cmdq.drain();
> }
>
> then after the read poll timeout:
>
> let res =3D read_poll_timeout().map(|_| ());
>
> drain_result.and(res)
>
> Because if drain fails during shutdown probably GSP is in some error
> state, so there's no guarantee it can come up again. So, IMO, it makes
> sense to say that shutdown failed.

Agree about the error state of the GSP here, but I'd prioritize
ETIMEDOUT over them since that's the most significant error of the two:

    res.and(drain_result)

Although even there I'm not sure whether drain errors are really
relevant. Once the GSP is shut down, the only way to interact with it
again is to restart it, and there we would be back to a fresh state.

It doesn't matter much though since `unload` will continue with running the
unload bundle regardless of the error returned, so in this case logging
the drain problem is at least informative. Let me include your
suggestion with the amendment above.
