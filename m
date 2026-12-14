Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D826E606A336
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 01:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uDATX68u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 377F310E831;
	Mon, 14 Dec 2026 01:24:45 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011003.outbound.protection.outlook.com [52.101.57.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43D0A10E831;
 Mon, 14 Dec 2026 01:24:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kGproAxo94vJKG+yeQfEzyRdWmxKECsEvFUWjHyH5Cu/a4LZJPdFearvHQS/sbUvzpOU3Q3h7CgxAEGMg452Tc25fbgD/ePkRsYGj1p4LUkABP/nN/pkABbcaOa0Id6AAWTgkXHoQONnhDNrOLjmKFK4rXyYNXtxrwVhqERgjF7XhudkX1bu7m/pamTI+oiVWr2KOqB7UGAl69OH+esv3n0RaVdk5VoSAMY0Tv5OjNX3hw2YWoqqPtUEYX6CImgEOA8ZmG/SlJzeTLpxA0Zm5oEfKYT23qjAcPVvpTtoXTUob5pBMM7DtX4T+0X8dX3HoPdMT0GQfzue4WKt2WlNHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nbrmYdOEWRbOiErIhAXVq23TeaEVmetQqqdnSd9snpQ=;
 b=tHyv2U1ZDjQWRg0K+2vgxGPfaUzet6yr3lc3KcGieEDbdKvRxOcRpN1VYuQoDMl0LvlpiLRKjm4cBBbaSqrA+DbT2hiBWsq6jjvVWGU2SsAAy6NIR1pAtDSw9xPVDSNWqRB17nI5YjEJA3yjdb2MlJqwwjEW4w9J/zZmpygcgw/fsEioS3yR++Q8x4JXT4BWupFxcQXWiHWDvb4TyTOOt1npUCfcZEfMJBA2WBKATknpycEj91sb8ib+mVX11MvdKt4ulCN/QM+00iSTdhsIGhldSE79a3okEF5YL5/Tkx+XFKQtsL+c3NS2g1L4BYBJL6Fz2z6Qw8nsnyqBCACVpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nbrmYdOEWRbOiErIhAXVq23TeaEVmetQqqdnSd9snpQ=;
 b=uDATX68u3oqnX8CJuwyceTo3iRjWl1GKY4++VRxtLhuS1NADHTpbhsyUH2Zo3lagTZxqjtCh6KVRtLCPIz6yKzcgDFa6e7jrJ/IQT0tA8/dkDIZ2AaB8hvW8tGH51kcEh0ggGIGjiQbuYBjU0YwHBBqaQYaJSuVIvD7C0ycEVD9l6ZXenAHJxx965buyLoCH7jaet9HTWsyckZmIt/Y49fmuqvueNOUAyg+p4Cvr+cwFxxx2euqdrV3y/rFLWCCiM2IwF7Tu0z6Z5VutSYQetF7jUeQ7Kiujn8TfYUDOLAanjDqtKecZW2BaWFmWVsTMCJN9yCZrJLTXyaWur+avtQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB9322.namprd12.prod.outlook.com (2603:10b6:8:1bd::14)
 by SAAPR12MB826020.namprd12.prod.outlook.com (2603:10b6:802:300::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 01:24:34 +0000
Received: from DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd]) by DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd%2]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 01:24:34 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 10:24:30 +0900
Message-Id: <DNK2ANIN92U1.26G27741V59JV@nvidia.com>
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 11/17] gpu: nova-core: gsp: drain the message queue
 while waiting for GSP suspend
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-11-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-11-0b869dcbefec@nvidia.com>
X-ClientProxiedBy: TYZPR01CA0004.apcprd01.prod.exchangelabs.com
 (2603:1096:400:361::14) To DS0PR12MB9322.namprd12.prod.outlook.com
 (2603:10b6:8:1bd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB9322:EE_|SAAPR12MB826020:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d776925-cb35-4376-ab2a-08df59810276
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|10070799003|18002099003|22082099003|921020|10067099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|11063799006|4143699003|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: lvM3gvOyKZIWBCSHQJ5phzeG/VxvsIeLDI77ejF+tOIIuq0l5C4z5ZIVSgkZfA9o8H/BHNkQ690jI5KlN7Su3PH647aiUu98ei2IqJ1mQfmlb+sqNIXSnwrsEN85QbkyEtMYB4b7yP8X5FPJCoRlvtKt6c6qpWyE1vSNStlseKgkUs90eGs+SPnAR+T81L4hWpyKtuo1Q/hdz2wDTR+gfZeWJSiCM68t/r+vZZVqq44713HAc7rwvOXLtu42AVXbUqqCdkuMEUscjlLA6UuoG6ai+yQvcQbDMgPh+MznT/LB1bW4ZmV024qiYZtPG6cDlSLK3QdOGDlc2tKu64xmgK4enz8EhwwLaDxm3hFaKORjcU3y+uUm96ftFayYhhvksfoP1y2v0nZTlbigEvgwkMeBmHNGARGfKkjBvj7a6x7uXN8HgNanpw1MmsQqosKxNoHfUqSwOeO526svSlR8rGHHCOWyhJxnXWfTxd88B3TZAgjpB6Rh1O+T3mr0MApk0UZ/BYT698r4zWBK5yHDFLWzonU5KFyRczuWQYe9Ei7rZxefml61cqiWsU6xqrKeboSD5hvHT8ElXo+hhhL5vUJupBnYsjxzbDndaD0CFTzKP4HN5Zq0Y5BzofQ7kCOmJ5A7d6NChmPtPU4JX/H+hblWlrda+dCK4C3KWWBAegLkIwmNNd7xjgfUn0RJG/RDD4RIoTVq2Gmg5hKKVrP9Wg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB9322.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(10070799003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003)(5023799004)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TldVcERQUUdiUm1jQ29BcDNOREVKWDZSYUhXQ1IrR2M3aWgwV29RckhKMGpG?=
 =?utf-8?B?TDlKc0xJZTdPTXNlSzExRWM3cStET2JHZ0dkU21nQnBwTUowM0JoS1RRbVdo?=
 =?utf-8?B?NUtTUW4xUDJNMU5jSXNjQUJGN2o1Uy8yMkR5MnhlTmg4UWtCbEY1R1loYlRl?=
 =?utf-8?B?eThsZk5IdXZTdWxzSEc3M0xTdUFwZk9JTVZpcnlCM3RYUm5EMkQrNFVzZHpu?=
 =?utf-8?B?NGxVR0pTWktUVldkUnJWNGNvZVpzZDJXaDZQd3VsaHA4YUpiWDBhU2dhVVBN?=
 =?utf-8?B?SXZ1bHB5Q00zNnZYOTFYME5TMUk3UERYcU1jRHM2SnZFa0RneW92a01SSDNO?=
 =?utf-8?B?LzZnaU8zUWlWQnp2VjJKaFpMZlljaWJ6cW56UHdBR01MS0dzN1lLQVZSeTNv?=
 =?utf-8?B?T2lyS1ZDakFoa0VrdUlWYlBKbkRDT2kzWlFpY0VQOFM5RGJSRC9yWmI0WU1W?=
 =?utf-8?B?S2lOMlovemJPU1FFN0lHR0JhYzNPWnVOZ1o5MkREUDU0YjhyMDZyZURaN2ts?=
 =?utf-8?B?aWdWVFFnQys4dm9LUkFDc1NuNXRRU1V1RW5uZU54aWpYYzAyOER1Nlc2Q0E5?=
 =?utf-8?B?eU05L2RUdUMyTGJQR005RURlM3UwUVUzTVI2U2ZSR2RzN3VGUFNHRysvSHdD?=
 =?utf-8?B?cTFRdERNb1FieFZnRlA5cWZDODduM01MQzhHOE0zTkt3V3dmRis0RE5xOGtZ?=
 =?utf-8?B?RlpjTDZSZkdJSlUxbWRnYUk3MlZjNjgyOGFxVmdwTW9NaVNjM095Tm1kRkRw?=
 =?utf-8?B?Ymd4cm05TVNsMy9ZQXFzdjlwb3JhNHRYTm1tMUJHNzFtK1ZEM3pLcVRML0FF?=
 =?utf-8?B?RFkxZE9nbjlReHFoTHQza2tJN212bE9ZZnJkbi94S211dnl5aWFQVm9wSjlt?=
 =?utf-8?B?NktkM0k2VHFITHdjN21MUUYwdWExbHJqWDQyVkhrNkZKbE9WazhzVjlkZ1lO?=
 =?utf-8?B?bWRiWmZ1TElBa1NGNGpaT0orMjVWU0NrUlV5MDVBcVdKVmdWWnFkeHlab01O?=
 =?utf-8?B?Qkl1SVJmR01RcVNUWTRtU3kwL3dXWG1ieTFwSUc3VXBWTnYrUzVwSFBFVTJs?=
 =?utf-8?B?SWZZNDlaYjBqWDhncUhFZlpwTHlad2RiZDJ0aGM0UTczRkhYK05zWFhmejdp?=
 =?utf-8?B?SW1leDhSeHhoUHM4bmhiWHEyWllYejN0b0RVMEtYVXJ1VS95QlBzaUhyRTZz?=
 =?utf-8?B?RCt3cUxyT1owVkZLR2R1eWEvQ08rMFZtTi96aXM0S2hCa2JnbFh5a0FESDBs?=
 =?utf-8?B?U3J6bVlsVm1BcXFFZ1Z3dy9hNitqUzVrbWVZem9qTldmV1lydzhNekYvS0hE?=
 =?utf-8?B?VkZzREgydXJOVUZKZ21TckZNaHNBa0RYZ1Vpd3RzUFpxa1NiMnRQNW9DZWQ3?=
 =?utf-8?B?YVMrc0JZajJSa0N4Nm44N2J3amFoR240SnJRYmRLWVV0eVVndmtwWXRhL0lH?=
 =?utf-8?B?WGNBVnNUbXo2WE5BMFEzVTJhalBwNHJWamF0VVNnT2JMYVpkYTBQdG9WT2hN?=
 =?utf-8?B?alJVT1Q1QnN5OXVBUk52UnlObjh6SGsxNWs0b1NXR2JiMVlvWm5jOHBJemt4?=
 =?utf-8?B?S1hTejB3cXN2VmxSN3BpekVEK05IZVBjTHk4L2dEMXNVNW1jbi9pcXBsZkdZ?=
 =?utf-8?B?d0s0S2F3QlFVdTU4SHdmbVIwNjJRcDdVOEUzWGxMS1RVTlpBNWVaY1Nobzg0?=
 =?utf-8?B?TWJhZVFlVVBLQWFtNXpWQU9VME94VGRDajJzMDZUZjRQZ092ajhhSTdFS2Vx?=
 =?utf-8?B?V08vWEJMQXRRS2xYa1RHRDA3NEtXZHNjMFlXbXpSQXNlZ2hkeGpTNHBIQ1RK?=
 =?utf-8?B?akROZ3NEenRnZXBNMXZCUWlJZ3BBNzBPZ2U5QVJVWXMwRVNuWU9UM3NXbDc5?=
 =?utf-8?B?QTcweG9UVmxrajBLdkppbEF4bmFnNDROdkZlOVIwSkQ4R1RwSjhTaGNTY0Vp?=
 =?utf-8?B?V3FBdXNodXFiZnMySmlSbFN1VCtFU3pERjVVaDJLdWhJV2lranR6MklOSm1M?=
 =?utf-8?B?UllKT1IxcXYyc1ZaNjZUdWJ1ZmU3YmRPeXhnbnMxc3FtRjBnVVZ4dG1ubTdu?=
 =?utf-8?B?by9xZzdiYzh2NGUxZytmV1Y4WWkvZ2E2emhlcU9rN0duMUREcDFDQkpSOXVG?=
 =?utf-8?B?RWQ2a2ZFaFA1OFVMZ1BMRjRQdGpVRGFmMCt3dGxYN1U0dVhtTENsOFp2UzVG?=
 =?utf-8?B?UlZCWXlXTjBnUGZ5TUhCVzc0Vnl4TjRSelVVdzVXaXRpY3RuODdMOEtqSkZ3?=
 =?utf-8?B?TzZERlNGTXVqcWZBRTdUZE1YeEk0MEF6UTZ4V0lzWWZzb1RMM2JWbUFjMDAz?=
 =?utf-8?B?cFNOQWJjTFlma3cyeWxXQTlFTytuUVZnazFiWUtEZ2trMEJ0YmFzazhMWmN0?=
 =?utf-8?Q?aEx2fNXd7F1h84+Kg50hTAI6uzTgS9JJSit6kUX2qRwGw?=
X-MS-Exchange-AntiSpam-MessageData-1: QCHqlooBkmOkhQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d776925-cb35-4376-ab2a-08df59810276
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB9322.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:24:33.9846 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +tuRjoy1rko8d985UjSI/2+LasCp6msnxBasOS3Ie14xxpuvN0+OrB1+6EyztsQJWvK9KCSlN6Fc+mu1amNhEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAAPR12MB826020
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 3:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> Unlike r570's UnloadingGuestDriver RPC, which GSP-RM answers only once
> it is ready to suspend, r000's GSP_SUSPEND command has no reply, and
> GSP-RM posts messages while tearing down. Because the GSP event
> interrupt is already unregistered before unload(), nothing drains the
> queue during the wait for the RISC-V core to suspend.
>
> Drain the message queue on each poll iteration of shutdown_gsp(). On
> r570, drain() returns immediately when no message is pending and
> consumes any trailing events posted after the UnloadingGuestDriver
> reply.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp/boot.rs | 23 +++++++++++++++++++++--
>  1 file changed, 21 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gs=
p/boot.rs
> index 2904f1ac7459..e19733e49049 100644
> --- a/drivers/gpu/nova-core/gsp/boot.rs
> +++ b/drivers/gpu/nova-core/gsp/boot.rs
> @@ -106,8 +106,27 @@ fn shutdown_gsp(
>          // Command to shut the GSP down.
>          cmdq.send_rpc_command(commands::rpc::UnloadingGuestDriver::new(m=
ode))?;
> =20
> -        // Wait until GSP signals it is suspended.
> -        gsp_falcon.wait_for_processor_suspend()
> +        // Remains `true` as long as `cmdq.drain()` succeeds.
> +        let mut drain_ok =3D true;
> +
> +        // Wait until GSP signals it is suspended. GSP-RM posts messages=
 while it suspends, and the
> +        // GSP event interrupt is already freed, so this poll drains the=
m.
> +        read_poll_timeout(
> +            || {
> +                // Check `is_processor_suspended()` before draining to k=
eep waiting for suspend even
> +                // if draining fails on a malformed message.
> +                let suspended =3D gsp_falcon.is_processor_suspended();
> +                if drain_ok && cmdq.drain().is_err() {
> +                    drain_ok =3D false;
> +                }

What about storing the first error here instead of just a boolean?
Then we can return the first error that occurred, like

let mut drain_result =3D Ok(());

// inside read poll timeout
if drain_result.is_ok() {
  drain_result =3D cmdq.drain();
}

then after the read poll timeout:

let res =3D read_poll_timeout().map(|_| ());

drain_result.and(res)

Because if drain fails during shutdown probably GSP is in some error
state, so there's no guarantee it can come up again. So, IMO, it makes
sense to say that shutdown failed.
