Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A83606A6AB
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Rqp5gNiR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F020010E1A4;
	Fri, 11 Dec 2026 06:22:26 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012047.outbound.protection.outlook.com [40.107.209.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9957710E1A4
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:22:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PEMbxNo/NqP8ySdvPuj27nC6OSoRWmkjrqdL4lp2lA6aUey7tSxNyDaX3vJQswVDI1aiu1wXRx0LVHTx29tYJimAPfYufMTpyZRB9+YmJwT3Iy//gYR/fm8BoYylHBB9eNsr2QnlLAbCYSvITjwl9cV/OSc34nC3LEyBxheCCKvJUXszqmLHlMxms7sxXmueqcIG6AHZPU6aabkNGM9yWO0byx6fs7eVy4ifJNqQAFqCg0gGd/aqUkBaSMUP8Ks/B35J5ETYdmUYaMWV/LQ9cTfbt1Td768H3+K7E6ADDexKfPE039a5edzWiWU714t3Rb1MkD/7+v7jnEOvk4ZGsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qkun3b9S66I/Mtjiabc3ZrhE2U0K9LAvHZVDVVeExb8=;
 b=t6lPBxp7CD8O5tvAzNcAaOcYV2+kcUeJ1pfDg+6Jb5lq6uQ+mCTPm71mkrW4VvWznqTXjSZHEWa+bYmmije56MEFZYStco+FZF4wKj2/VEnXxsJM477MJp0m4xbIr5uiV20BOcD+yejsJTb4Fy5eqxgIqMoQ+LS2K+nafv+rIVI55LqXJEPx7L+DrganZ8h+nYSv1jIeh+8yattVW7ed1dVgVMmbE2RDplHsPDx9k06pdMvnvT6R9WH3pRRFq8vNst7XChSqIrif2Rr9N0396to6QIbEqdoawkVpoNNEZ9dOMgut0ITWWqE5hk7g9Xo2CZXK+DCNQqkNH+7wOeBa7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qkun3b9S66I/Mtjiabc3ZrhE2U0K9LAvHZVDVVeExb8=;
 b=Rqp5gNiRofYVrH1RIMjAnqdLoU9e7cHYnIH2g2+6O9Kg++NkKWiJM9ABoboxyjgra4zYaV8+4SHi0ourVHUdd3vRtI6XE2I5Wdw85nItUEIX9oNKVHkaoMep9FaGhYiLbfDG4dMovjRXBFsm1pR3DJrjyVs3BnzNIll/3Jsa581b86izYr5jwegyx90O2+hCbon/CafKwu5JjCtAncbmzYOlPtwxMjmTxusHP2+3LUd/8ryEeNLV1qiseb4LQOvWOAP8gqPH5u/Ls2CFUsrydD4XLIAKU8UjOofdNRicjpRdrqnvfvW4MhnCBB+8HriwYlPWF1HHlurK2icVXRSNew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by DM4PR12MB5770.namprd12.prod.outlook.com (2603:10b6:8:61::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:22:12 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:22:11 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 15:22:08 +0900
Message-Id: <DNHOQWJD076X.1H0NK0RKRB1ME@nvidia.com>
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng"
 <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>
Subject: Re: [PATCH v2 15/17] gpu: nova-core: gsp: delete the GSP sequencer
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-15-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-15-0b869dcbefec@nvidia.com>
X-ClientProxiedBy: TYCP286CA0205.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:385::9) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|DM4PR12MB5770:EE_
X-MS-Office365-Filtering-Correlation-Id: 4deb9cac-025b-4242-6bed-08df574f175d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|10070799003|376014|1800799024|366016|23010399003|4143699003|6133799003|11063799006|261009223027099003|921020|18002099003|22082099003|261021121427099003|56012099006|261102123227099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: MuS5cH+KRdc5fNXYvLruC76I0qzJYdpNOMjyL8QVQBQZaoK/0Xry0IDNDQxgIPZx9gfHX7FpHtNOqeVUQjEOYh6J6sH5aWxySofZMDbYFu490koKy6gP1PDFpl5HBzHgDpmNx08r2Izz5jd3bFUa24uDKnQt+ljF6YzUZvxceeBYzc4tUItJJ4mmZdiR4FAEt8vTDgLvx/dLQoYqGq9ArnHUlXpbHJ8fCYnmRkGnhDYtVOBe4xVW7o7MZO2D+H/IpCPOicwq1VORxfN7BvcKhNALd7/ihwdZMD+l37ud+7KOJOPdR4f2YzgZyXXyLlK0MneBbQtYlxfeGNVXWD2YDNLMhdRFtCmzzS6LiNVNnO0NvntVAur+3IVu4RuC9TlQoPriDIHxRPHkEyuzo/YnOXqkcvWFHDotXwEP5O8Kpejy51I/y8djGc2MQirezD4IuW7vUpM0q+i74tHZQfpbPC9Bexj9avgvA2uAl/A9Duv4qzqTkncTYsZL4Kf2kuk0qiH/zarfH45a245pLAVfd3L4azSvfIMjOXj30FHbh5aQnJlO5la9koW5ZXMfBWqunlCZFLZ4lMUoB9XHu5T6cb/ZB8+egSZa3vVmbFPbxy+Bok+pH7tTAyQlnUDCW3GeZSX6Q6JjnFsbaBJ4mgwfpTHtINFyEACz8fvYD53qp7qzE50iiHXltH2TCqLYfJsjZNaiV9LaOXle/CpynE4/oA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(10070799003)(376014)(1800799024)(366016)(23010399003)(4143699003)(6133799003)(11063799006)(261009223027099003)(921020)(18002099003)(22082099003)(261021121427099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TEpybC9yL1VoaVIzQ3dJT2d2K2h1ZFdJNlJXRHd2NmR5LzRBMEZiRy9CaXV1?=
 =?utf-8?B?VS9ZNXR0cGRNb1lrUjR4OUt0Q3B1TmhZUXlzbkFJblE4N3owVW1pSnp6Wkxx?=
 =?utf-8?B?dVAvQkFNRzZMSVgwZy9lWW9sUkdMQTBvOENjdytHV00ya2lia3VZWlE4REd1?=
 =?utf-8?B?dU5udHJQdVpTTDBHT2FMYkZMQUVJc2FiYUFjRkpvZHVrT3g2QiswYkt6NzBh?=
 =?utf-8?B?MlZmR3ptQ0ZyeGkvZTZRMWFoWm5aUkw5QjllaGs1RUIrbWZjbzJHbkdmNWFj?=
 =?utf-8?B?b2NpdFFGV3U5OXdUWVFXaFFrQXhXRE4zN0hGbElndFhMb2FXcUQxMmU5dmZR?=
 =?utf-8?B?dlF5NFRFSHozVElTYSszUVphQ2owcTVrMXUwb3pOczVpbmVEUlRqNkExc2F3?=
 =?utf-8?B?KzhJYTF2K05DSm03SGgrclY2bnI1d3BGOVhRRmdBVFJpSWxPc2dwa2FpV2Rz?=
 =?utf-8?B?aGZYSTNxVU54RlRVYmJiYlhUUzdCdDlvVXlNNXpwc1h0TFVFbEVkWUlYaXVy?=
 =?utf-8?B?WFBrckgzbUhPcEVoOXQ3czNwMmFZQlhMSWw0Nm1XZVNqRklFTmtzaEZ0Q0Rz?=
 =?utf-8?B?VVZWZUFYSHpaTmhTNkpuaFVBQ2hjYU4wb0lPVmVtU3JhQ3kxMkVYN01QUk1M?=
 =?utf-8?B?Q2d5WC9PVkowZWYyOTVrNHBucXRoZnJlcEZlZjM4bTJ4M1RNclhWL2wvcGd5?=
 =?utf-8?B?TkNLUlZsTTRwcnpWZXV2eHp6S0ZlSUw0Mk9zdmtPbldrUEVRT0s3OFNqcCtR?=
 =?utf-8?B?L1JDVXRpa1Z1R1JqNHBJLzJ1M1Y5d3E2RWtWNTVqWTFub1ZRY21JMXA5WmNa?=
 =?utf-8?B?MjlKaGFTdWIyek02dkk4YnlBSXdEZldCQ2dwd1MzTmdjWUhmVWpQUEROT05P?=
 =?utf-8?B?dXRabnZPaHBYeVRwcXVLM2QvV0VMNXZvSkYwc1ViVjNOSGVKb1JIKzdvU01y?=
 =?utf-8?B?U0taVVo4Sjd5T2swbmhKK2RwcE5FcXZZeUNPdGFQYnVCN2RZMnNLUHFCWW9m?=
 =?utf-8?B?MmVrclF0eWJXOWVDbDhwWDk1T2NEeWtvVm93U095YzRtb0tlQy9zM1orWjEw?=
 =?utf-8?B?amQrRmdyejNTdUg0THc3REJFaDVsUkJXbTRtcFhvWVpJaG9tOGZockl1R2U5?=
 =?utf-8?B?VjFKUHlxTE1id2d5QytRcURxd28rWUNUQVZ3QnpXa0lIdGxWYW96R1RidnJU?=
 =?utf-8?B?NkdzcWdqMGszeGI2WU5RUll5L1ZHSjV1bkIySWRWTm1JRk10SENUb21GY1V2?=
 =?utf-8?B?c1BUYUZtRndHNVgzdjViVEozdU1NdVg4eUM3TjR0WEpqTE1xMkV3WWxuQUtY?=
 =?utf-8?B?UThWRU1NSFBtT1luYWN3S2NqT0phenpWdVNxb256TWFrazJTYnFvZUpMaVFz?=
 =?utf-8?B?OFEvTDhxVVJtSE1MRVl1RkJKU3pzSXpOMHZ5b21xNXZNWkUzZmduMEdNQlpN?=
 =?utf-8?B?V1FHUjdwVXp1OU5jcTRWNFBTNUgwWDAxRlhGdXJUYUpaTGV3RVNiZ2F3bDVk?=
 =?utf-8?B?aDhZM3hXWmMzRWZHc0xsaHExZFl3T01pWmpSV2R4TkFNVGRKbklZRW9OWEZQ?=
 =?utf-8?B?aEJSRTJLMklUT0J2MlZKUG1UTTFJek85WEUzODFINmZhN2g5OWhCZlArWWxY?=
 =?utf-8?B?WmNUMUwwTmNNblZVVW1ZVXVVVU5SUjBicG1Gd2dEUDczWmlhY3BTU1dMbW5I?=
 =?utf-8?B?b2d0eHkyTDV6cXlVZDlKOHMzdFJyNENQKzhJSHpXUHZxdm0yalpMQ0g2d0d4?=
 =?utf-8?B?KzBWREhJeVRxR2RJbW5yNkxiTlVRbUdPdS9udWMrSFA1dTMzTWxXQ1VuY0ds?=
 =?utf-8?B?OVQwQVlVS0lvQ1JpWUVhaTUxam1zMEJQbGVWVzJjdkhIaHdzVGxxWTd0a29z?=
 =?utf-8?B?ME1jZFg5cFdnMUhEbjZicG9KdjR3SUlOMEoySVhaTHhZcFd1K2d3bDJRQktI?=
 =?utf-8?B?d0NyMVlDeURPNWRZZmhPUWV1S0s3c2Z2RUFPQWpKeGlGZ0tUcW9BckwrOHIx?=
 =?utf-8?B?ZjBRWWhHTjExRGxsRHd4aEpHeklqRFpYbkkxZ3NXdnNxK09DYVo3TEZXbFAw?=
 =?utf-8?B?NDQrNjI5L2Nxd0dZVG4rSGVLNGFYREFOd096QjlrRXZhd2tXdFBmbkp4QVVR?=
 =?utf-8?B?SFJlZmQ0ektZT1RZRW5DKzJWK2ZNckZ0OGNUZkVKV0NvRWNVYzVDbWJ2THdG?=
 =?utf-8?B?cjFpMy9rd0tsa3RQSzd2UHk0Z05NSENONlpoYVBKS0dRNlJsSCtOZ0RyVHJY?=
 =?utf-8?B?VWlRZGdVNnRSNUdMTGoxTjZaSUdkKzVTZWRNaXZjQ3FYdmtIYWQ1bUtZNEZ4?=
 =?utf-8?B?elZXR2RRbmV4UWE4ZXdpZ1pGSzBhR3ZqS29tMGlRM3JuY0FFTXVFakkzSlh4?=
 =?utf-8?Q?mT4IrRGVpkiDO6iwJVYM1P82fBGUYS8McbMRirhA9tGyY?=
X-MS-Exchange-AntiSpam-MessageData-1: qavtXvQy1ZEh9g==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4deb9cac-025b-4242-6bed-08df574f175d
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:22:11.7852 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q0B4YXtSpu4RU7ElQIj8gFS6x0r1LiC+nLmxgl6OoEuIb0rJ31c2XVz3/u8evGpfIBlCfs1R78Lf6z5VLBi1cA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5770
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 3:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> With the switch to the r000 GSP firmware, load-and-execute GMC events
> replaced the command sequences that the r570 GSP-RM sent for the GSP
> sequencer to run, leaving the sequencer module unused.
>
> Delete the GSP sequencer module along with its firmware wrapper types,
> RPC event variant, and the post_boot HAL hook. Also remove the
> now-unused `SBufferIter::flush_into_kvec`, as we have `flush_into_kvvec`
> which is a better alternative for future similar uses.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

... and of course the last-minute change I did right before sending
broke the build, so please apply this on top of this patch, with
apologies for the noise:

diff --git a/drivers/gpu/nova-core/sbuffer.rs b/drivers/gpu/nova-core/sbuff=
er.rs
index 2cc9b430bc2b..6fe6d548005f 100644
--- a/drivers/gpu/nova-core/sbuffer.rs
+++ b/drivers/gpu/nova-core/sbuffer.rs
@@ -160,6 +160,7 @@ pub(crate) fn read_exact(&mut self, mut dst: &mut [u8])=
 -> Result {

         Ok(())
     }
+}

 impl<'a, I> SBufferIter<I>
 where
