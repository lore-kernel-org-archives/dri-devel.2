Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E2D606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 01:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DaisGxxY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BB9210EB7F;
	Sat,  2 Jan 2027 01:17:07 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011021.outbound.protection.outlook.com
 [40.93.194.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 896B010EB7F
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 01:17:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SBDO0Gla4u1Tx7WTH098xhff21ipxYSauxSnfkWl8WU0Eu2j+eIjQZtF9k1dYpZh0300mF+sJeXQ26sed2kRFpNJR0Uc+Jrpz7VpQO8L5b56nV8tvvQzwSo7rgl4XcI6eb6WMwFNDxfIC6RnEXTC4hWzBO0Qq4XkdzSnI0b/OeB4/BtxW1ZPRmA0jcCs8noS4Ea+kJ1l1dytPtt9zx6vpkX7zXoQit+dcv99a6afSxntpAtZ/hGfMDmsNpfUyWnexU2OeNlF/jCZ1v3DXWiNynX1Dk86zBZ6JXOodFyeu2ErFzbld98T9n3o2paxg/MrW6yFXHcZOPPrPwZLAQgPJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G7HEWuLpXkFnFeupKt8FktKz0SVczsR7218f5dddxoo=;
 b=j6QgPGjJ68Kk0ElW57QM/qrWSAhiAdNNbutyh/HB7l/PBAoqtDOM6IniynpziY/+Al0gqnRtEhXEpxmpwXDDBt73dnaoUCjqM7iVqRpb7JE4idtc5uVbGAeX7oHQDxuj/c8510Aaxx3Tphkkzj71OdFS35fP4BEQ1L9/TRxdPAjqAesX7hj8IVWHVTwDTrm2HpviKzsFtdRtmkGycYEFdSIiNtLP21TtCfGaCeGnTZ2VQvWwyeduYvxFgbrjNLHuYBguW7oOfTGMu74q4GpOVspGrzq1h4hZPTSuOJv5GCcSEN5VF7SjPzu8Nm4cxMNPqtUKGyjOlSNjuI2TrNZ6qA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G7HEWuLpXkFnFeupKt8FktKz0SVczsR7218f5dddxoo=;
 b=DaisGxxYN9W6uT2QYLlnh5H2FJcfDgCLGwAjEV55y868ZZMGmsPV7MhR7XRUZsihuS2OAKLrTp4ea93yVSUv1GGwMX30LCuav3SiY9FOyB7K6OFUX1oPbyiDrDa4gJWLgDkKJZi03zbWfFuSG8EG1zFh9k6zy0iG8cYjilzPtrHW17ft4fu5QhTLVXmfMWex8T7cveARC+/5FPyfMwRojJESWgbCxpWKMBDNWefURxtC202zqeMV63KOvAOPciCRA/4bEnTy1l7Xnzxr0ComIJoiyPKh0kbqwYPm94iN1vT7Kq4JAXjxxOPR9I5ocbiu1kzsY8XZPKSZ1aTRPBQ9zg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by SA1PR12MB9004.namprd12.prod.outlook.com (2603:10b6:806:388::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Sat, 2 Jan 2027
 01:16:54 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0779.010; Sat, 2 Jan 2027
 01:16:54 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 02 Jan 2027 10:16:50 +0900
Message-Id: <DO08152XFDO7.3BVV2N7DJUP2O@nvidia.com>
Cc: "David Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>,
 "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary
 Guo" <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Janne Grunau" <j@jananu.net>, "Asahi Lina" <lina+kernel@asahilina.net>,
 "Lyude Paul" <lyude.paul@maintainer.cc>, <dri-devel@lists.freedesktop.org>,
 <rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH] rust: drm: gem: shmem: fix SAFETY comment referencing
 from_gem_obj()
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Amin GATTOUT" <amin.gattout@gmail.com>
References: <20270101-shmem-safety-comment-v1-1-231bebb64469@gmail.com>
In-Reply-To: <20270101-shmem-safety-comment-v1-1-231bebb64469@gmail.com>
X-ClientProxiedBy: TYCP286CA0301.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:38b::17) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|SA1PR12MB9004:EE_
X-MS-Office365-Filtering-Correlation-Id: 644e7d67-52da-4395-d9a3-08df686e1638
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|10070799003|7416014|376014|366016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|22082099003|18002099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Y1Pm8bZm6rZFS5vu7dc+lsX0yGsaaZbmxLrSWhuigmNVvuxxxfrHH7+AuN96iIHFXr6Txsaf88nRsGhPhCXRaeXV3bNmJI4KnQXSMzTImkDcwSAz8cIyXfFQIq2d+1MWPgqp/X/MZTgWq7Fl9vBy3/Z4A7S/H9GBV4Cqa9+GpHmmXBOLbzSI6mM2aqMlRtUprKr+vt9vQvdERJPPtgZPhDe1KFVYPBN1YP8xDWunwH8pHu4bvhsLqE3NZUbGk1VSwiTWb8YVnEgooGai1IYF4v+CG+Y5ZF3P2ieMhmcZyp3ICb36Pg8PPDNszhbldM8KILz67m1oK2NIl6g5CN6Ac1KkBtEbiDlaVQSqbxSReb5pDJMkzbmEyzaAyurQDmCbmlxAnnVG2DNQyH5Uyq2K6fOsCTdnP7Spx4oeasqvA7be7yfvvn2hj0cDlQ/xj02Ds+l/HerGXcPi52gsznl2/HhSrtV7lvXXAvhy18TNj7yEFh4oTUZJ6zVH4Ru8DW/9fuxAodH/gsH761iaE7BJTt2/IJVbUoZ1AXgUz3d946vanjK/QPsMbqgXQTbYBUNd22lox1WAJL9BHtpbCtHb9naC+S5ca17ID5OSXvshvCAHgvFiBBKMHt69ttaiibGvDqP/XACcvmj5HQM+ej+P58jyAKlNvkpW1NBqaujUNZA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(10070799003)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z0NXQlhBWmZwcExoWFl5SEc5WVhnRUdwWEpMcnYrNE9vbEFXYnNpRWdRblFo?=
 =?utf-8?B?RmlIUkFTSUFXaGVQMHh4NlhvZUhvbHRTVDJ1bXRuYms3VGY1VmNjMnphMUdB?=
 =?utf-8?B?dlN5cjloWnczWU9oMXdiT3p4QmVvcHBYYjBsSlNROHp1cWwrVHZ4YXdTU1Na?=
 =?utf-8?B?WkdablZlazRseDhQdWgyM2k5dEpxaEhwMWwvTmVkOEdWZTdYNWk1QUg4MmRM?=
 =?utf-8?B?d0x1MzdNVkVpSHQ5VlRYaE90RXh1VkI4c0xlNFZ6a25TMllta2phdG9YaGtJ?=
 =?utf-8?B?K0MrcXMxeXc1L25MdEJ4N3BjRWl2Y1Z6NEd3VU5ZdHJJU3NZNlVjdGw5ZERB?=
 =?utf-8?B?VTVRWTk5LzBVTzAvQ05ENDViNjZoMzVXWnRLVml6Q1J4bGs0N08xRU9SUmh0?=
 =?utf-8?B?OFNaUFNDN3ZzK09uVHlkeE9VR3lPc3Awenk1Qms2bFNyQWkvL0JUMEdibzBx?=
 =?utf-8?B?R3R4cGdTSUZkanphNC9Pc09OdzBRSGtJdlU5M3lSRFNQdmhHMksweVUvUW05?=
 =?utf-8?B?eEMyUDF0YjA3bjFReXhyRERXaTZuOFlkK2dTeVp4TU5oZGtCNkpnTWdBRVVL?=
 =?utf-8?B?am5zeWM4Z3FNQ3pYMGVnMUVDajZjSHdCcnVtUUQyUXBWem5tZm9DU2hUSEkz?=
 =?utf-8?B?bGhiTzRxSlpBcSt0WCtIWEoyL0RwQ1NDOWNTWWRaaGgrTFd2VEpXK1lFeW9V?=
 =?utf-8?B?aEU2cGhpVUlDQWI0U1plc0pZV0xtd1F6dlZSRmVvb1BQeVBJc012QVNkMUxp?=
 =?utf-8?B?SGgwZ2dTaW1iY29xWVViVXJ4QWhSVkgvcmg5bTBPemdBcFlPT01NK3I5TDc3?=
 =?utf-8?B?alpscUR6SThjVlI5d1RwZi9yVkw4WUROK0RxSUJqeUlzcGc3RDhkU2tMbzZ6?=
 =?utf-8?B?YXZBYzZhRFJ1R1V5RW1nR1hnM0p1ZHZJY2o3NjBscHFqUnF2d0d0cWtKdjdq?=
 =?utf-8?B?Lyt4dzlQNlRLOGJleXZiV3JGNGZrR2pQTkpmV3VQcXNFanVwZnp5QUgrVHpi?=
 =?utf-8?B?aEZ3V1lsMWN2Y1NGZXFNRzVBenV6cXdlLzhJR2RwaHQ1SWdiUXFLRW81dVpX?=
 =?utf-8?B?dUk4cHhXQ242SGhBK1YrcWxTRkZRenQ1NXVrUE1hblgwblZ5MEZMb1VyZkRC?=
 =?utf-8?B?SnRJaGFKTWJ0cThUVXhYSVVUeklDUFZsSGhYb2YvT0IwbmRNUGJwVmg5cW0y?=
 =?utf-8?B?QkxDajhqQjczbUkwRk9iMGpUQnhXVE1ha1VTdmN3VTZCTFVmdk1PUlgxYnVJ?=
 =?utf-8?B?T2xzT1BBQ21qQkE0bEYwL2psNldjZlpaMVFLV1lrSWpTKzVVSnVnd01taExU?=
 =?utf-8?B?VE53ZVJMNkJLeFJDbEpFSEpXQlNGMDBxT2t5dTVmaFFpUFRIZTFSL3h1ZEVn?=
 =?utf-8?B?WU5MR3l4NHhMK2FEM3BZakdENWs5djMzYzFsZU5lVDFyOXEyNjQ4OGluMlAy?=
 =?utf-8?B?Q1JCOGtHbDdmKzNlK0dLeDBGaUpSSmtpa1NpaWJ2d29wVWcyVUtQV3FqbXFT?=
 =?utf-8?B?SGQ4ZzdHKzQyaWh5cWRYaDNrRkZGL3dCZHpZTUJsNkF6Y3ZTSmdXQk9HWmEz?=
 =?utf-8?B?VHZRbHZVZnVVVHY0cjl1ZDhuWUlJNW5MR1VIcVBSeU9TaEpvRm1sVFNlRWF2?=
 =?utf-8?B?MkM0bzhtMUw2MEZiYjlha3Fvdk9GVmY5UmtSYTZVZENjUEpFbmJxTUM0YXk2?=
 =?utf-8?B?QWY0WWFkSllFTm5OY2I3Z004aS9qR0tZcTN6eno0aFNSYUtRMG5IZ2I4N2dr?=
 =?utf-8?B?cHl0U0lYNm1MMFVhOEZpR205MUVqakU4bzJzamRmcXNiWElTN2Ftd2xibG5C?=
 =?utf-8?B?OGxJblpNSkxrNFpLbTFMRnB0TGRsMFFzSUJUbVRZbG5UK0VXSm5HSmZKUmFG?=
 =?utf-8?B?VC9Ed2tTUlZBVlY3aGpEamhhUlNVaXFONDRWRjVjWDdVRjVVeEtoMnpSRWF3?=
 =?utf-8?B?OHAzMW1vQUIyNk56Rk9jSkNYc0J3WS81Y2lHbGFCcjNCVEpnVFRLUjZJYlJX?=
 =?utf-8?B?RXQwVGZHemM2Y3VwcXA2OURJV0NNUGQzTTBVbzVSQm0wMGRwd1ZCeExqYTlk?=
 =?utf-8?B?Rld3Rjd2ajRIaUQ1RHpCTTBVZC91QWJzM00zcTZHRFpqZXhkQTdjd21HL3U3?=
 =?utf-8?B?aWhOK2duZUFoVjF6QjB5RmwzWFZZZzJMQ0NFNmlvMG5qcVQ5R3BUNEZUb2Nh?=
 =?utf-8?B?YjlrUnhCQXRIOFM5YXlWWW16NmYybjZ6ZlhTU0J1RW42OEVmeC83WEJnbW5V?=
 =?utf-8?B?VGV2ZVpCNWMreEJuNGh6cUJLOVd1R0tkZHpxeThNbWRQR3REYlNIN1NuTTdv?=
 =?utf-8?B?eEttTkhhR1M3Q3RKY3RXbnJWblg4aTJIUmsxeVFWMFpjbXlZRnB4MloySWFC?=
 =?utf-8?Q?wE0QX/RiXrOl5VhMfsWPruCrGfa5nZ9nx5LrNZA4uOKvI?=
X-MS-Exchange-AntiSpam-MessageData-1: uqvx/E+JSnCNbA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 644e7d67-52da-4395-d9a3-08df686e1638
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 01:16:54.0487 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Eh94yuUvbQxwfa5wdtbef4F8sqRQx/aLh1QY+BWEb/AxnaBkrrRIVuta2HVscnnBSxHW1mDMXXIoMhn7CmAI7w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9004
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Jan 1, 2027 at 7:26 PM JST, Amin GATTOUT wrote:
> The SAFETY comment in shmem::Object::from_raw() refers to the safety
> contract of from_gem_obj(), but there is no function with that name.
>
> IntoGEMObject::from_gem_obj() became as_ref() in commit 36b1ccbfa0c2
> ("rust: drm: gem: Refactor IntoGEMObject::from_gem_obj() to as_ref()"),
> which was then renamed in commit 917b10d90990 ("drm: rust: rename
> as_ref() to from_raw() for drm constructors").
>
> Use the current name, from_raw(), in the comment.
>
> Fixes: 80df573af9ef ("rust: drm: gem: shmem: Add DRM shmem helper abstrac=
tion")
> Signed-off-by: Amin GATTOUT <amin.gattout@gmail.com>
> ---
>  rust/kernel/drm/gem/shmem.rs | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
> index 2a07990ef366..97416d87a9a1 100644
> --- a/rust/kernel/drm/gem/shmem.rs
> +++ b/rust/kernel/drm/gem/shmem.rs
> @@ -370,7 +370,7 @@ fn as_raw(&self) -> *mut bindings::drm_gem_object {
>      }
> =20
>      unsafe fn from_raw<'a>(obj: *mut bindings::drm_gem_object) -> &'a Se=
lf {
> -        // SAFETY: The safety contract of from_gem_obj() guarantees that=
 `obj` is contained within
> +        // SAFETY: The safety contract of from_raw() guarantees that `ob=
j` is contained within

nit: `from_raw()`.

Regardless,

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>

Drive-by comment: the block's SAFETY comment appears to be incomplete.
Its second line turns a pointer into a reference without justifying its
validity (which can also be derived from the safety contract of
`from_raw`).

The second line could maybe be moved into its own unsafe block with its
own comment. It also looks better as multi-line `unsafe` blocks are not
common and often indicate this very problem.
