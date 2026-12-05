Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B10606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 17:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FbvsK+FG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7E8510E920;
	Sat,  5 Dec 2026 17:59:52 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011009.outbound.protection.outlook.com
 [40.93.194.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C72B10E920
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 17:59:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uCbtR8LNEO1qnpiAKhpWw45ZrwwaqZtmdGiaNRanzttrlcoiYLjJCwrf1f5AnHZAO5yMnqJAbhgVOo4r5X3Yjb0k389waopjIHMdBq4TMrwYlQLbfXMtxFLo+8ImSBOVyBbmYpF02q5stJI6CNliUqgeXj1n6mfYVKZXMBbuuP5907n28pFphw3TwIDpXxTeM6059nJZ+lW+sbxoRx1SNU/CidnT/7+k/3FJClPnruoZTItUoYYJauQ/8kUytjMQQptwiL1aNqhYsR3M0t+RoRPwCrCcbhjW+SE7nTLx0tAeS5z4Pa8hulpPQ0tblbaNliihwdop/X+UAtYloEbomw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QRdAmNU5pheHRuHxyyU46CQaE1yIwnEbo5fkaG9dOKE=;
 b=vYzi6RFURSLCfIPJiefTrR+ou3LWLQ7aebTMDjgtHHvL7U+I9C8KE7KJs3qQenjF8O6/nw5EFk4bnWe+Zpxb18utOdGtfJkeLCAK937x8b0ASDCxTNY565Mar+fczuiQ4KOjCVPZo26OXqWdDODfWURGkl2h6YoOkGX230lVUa706/zqj2qXiuIh1dcJcqvqsTFfwwernmL1KgqSmspYptp8vL8fuk3yr4rukZtSdV7OsDJuVaW2R6mP4TdjmJ1eioJLjdqukSDcZIGOihu61u0fhWS2ZwUjqN+rZYnIx9HL4gK22n8Df1A561YbFgllgZ45WjfVrYLgU9Yyf9A4gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QRdAmNU5pheHRuHxyyU46CQaE1yIwnEbo5fkaG9dOKE=;
 b=FbvsK+FGHSSkhK3/5oYD3UCW3XFSLgun3sYt2V83JFfADiEJuU6ENTUItHFlf/N7GuKyrxgkIUog+rFkTBVtiMRbNSIFQo3FjYN7CEFPxa1vMwnZfZokalsveIj+6uIpBTKW12s0MBacH+f+GYaOH4YaUCctEykXArgCAspgzaDbONKqKT0ohGPBiKs2eT44e0IA5aEwEP7U5zOX8NVR+8LP+h+zGoI9IEwsbmr9yWBlLiSFHUPzmHqmiSHxzMFnbm3+MIV4WD10DoHL14AdNEbB1VsNh+JkYUQY/0vVv5EOLWV7l1EPjFduG/RpAlcK+6zaiZwUN4ub3/3Qkpvl6Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by LV2PR12MB5824.namprd12.prod.outlook.com (2603:10b6:408:176::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 17:59:41 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0688.010; Sat, 5 Dec 2026
 17:59:38 +0000
Date: Sat, 5 Dec 2026 12:59:33 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Boming Kong <michaelkongboming@gmail.com>
Cc: rust-for-linux@vger.kernel.org, ojeda@kernel.org, acourbot@nvidia.com,
 gary@garyguo.net, Danilo Krummrich <dakr@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Yury Norov <yury.norov@gmail.com>,
 Boqun Feng <boqun@kernel.org>,
 =?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jakub Kicinski <kuba@kernel.org>, Alex Deucher <alexander.deucher@amd.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Jens Axboe <axboe@kernel.dk>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
Message-ID: <axQVXbwbR-U8aMIp@yury>
References: <20261204034830.117532-1-michaelkongboming@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204034830.117532-1-michaelkongboming@gmail.com>
X-ClientProxiedBy: MN2PR16CA0049.namprd16.prod.outlook.com
 (2603:10b6:208:234::18) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|LV2PR12MB5824:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d008db7-0946-4873-2328-08df52f986ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|23010399003|376014|7416014|366016|18002099003|22082099003|261102123227099003|56012099006|261028144727099003|261026140227099003|10067099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261022105027099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: N9k9oypar7anxNmAxYarJVVZmoKYsKqSMZnd1Gbp8MeQpwRdONAwbZwlZlCSuU+7Tt52VeMIW2OUmGda+GV9BfGskrNiyhHxVBU6gzMIOHO3uCg2pDD7y7hSCBu6t5WMsMLSuCEsFqyrZXN92Dt7va82qU+eD1AU78zusPFdxMo3Kx8DA/Syd+sJoKG7NyA/YXXqoq/CKaotxnHyWeOg3IAUmRreRIM4R6e3/iSnoCXkgIe7b2MvsVB0tYADVEEmRf7FVArDRfEEm4pYyJ1KyLVafWF2RY1gjyA5d7EKCCYv6d77ZeCuR9m44H/hJ5NpdDGQJemXWIAA4u8QC/yLMWegqjK6KYjbvuQMspn0EHJdhYoWVRbTFTLUb9KNHq1ZWKuDOy/FSwYcYllymVHU7X2gwELuMLspsn1vVBOd8Zcij0YlWMmgoOqHmv2GoBqlOayn+AUl02tk0kYAoIZhW7ccSJuNC3sZvq+sIODtS15qzAzRYvxteA703cjmn6zmvfrIrHeo6mjhI5qLHCc3uKyR4dByzrOoumFUKKC/D+sg0BhI0fn0+VyX87FCDFb7DZuLTtR3BdupLPDuazhcwjbnNnODPVgdv7ixERUY1E86T+ztjqc27td9kiOTYKuxNbXbB0UuQCDHb8mRHXZxiCPpfcv57DJAbe7B2fy8wnM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN6PR12MB2814.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(23010399003)(376014)(7416014)(366016)(18002099003)(22082099003)(261102123227099003)(56012099006)(261028144727099003)(261026140227099003)(10067099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CEv5zt/A6Y1BfC3NdOLXY5HtL7bI/OJg4fKVqu5QZzyjx8UX+prBUQ+v2XMV?=
 =?us-ascii?Q?YgVDDQJ8+RhH2YfQuXkRG5fjjM0Yy7rXrcDNAv2OLgloLGMOemUudcBCzUvq?=
 =?us-ascii?Q?pHKsia2AjKsWq+rjTty66XY6d8648AVW0z8y7U0qnb4RERK39qSXeK/1TIc1?=
 =?us-ascii?Q?y+LbGZ7SbiVGTGzrd7+xLR9bmRNq3DZD0ttFXCURbdYMMJblJqkObrfO1Up8?=
 =?us-ascii?Q?8WerrPCNmVcKqSKHtH42UMrXXtfG2fZwCNuNKL3G6E8DqeVxVVb52pK5Zt6B?=
 =?us-ascii?Q?MHo94MZ7EwWPE1z947ck+fGNpM2cURR0gafEJgVP5Dop79oHxZ8iwDCgtjEC?=
 =?us-ascii?Q?J9YinY4sjkeW5whLK7kmZx35oUZ1SM5lMV512eMZE9RyrgWto0fRqhIB3v5x?=
 =?us-ascii?Q?yG6aof8+ZFCgPvI+F7egclgxypS4W6q1+dT3BJfoS1PNKG8T7fwpJmhLUI2G?=
 =?us-ascii?Q?nh8oCKfXCX5zHjKHcJ8qCxffZXC0NLFjc9NJCGWbpy3U98LPH0jIn79KeMbr?=
 =?us-ascii?Q?Mb/vtlspjKF+xN3bDafItU1xHbVDilcrNcPVTSWXIwukTVny2m6IaDCNc2vo?=
 =?us-ascii?Q?xvmxXCIBaET9MHtb7JSMYQ4sREahljH/c0BQ0JhFq9teHJxmnMLXiaGfQCRd?=
 =?us-ascii?Q?K5RjsdUfYCcs7FjLPfx0h6O/BkHmZCCjWwVtvV0dN58zQij6mtjb+YWOeVqX?=
 =?us-ascii?Q?F5IKEXhNi/Tn3p0GiGAT1eYJQW2BzKUbksU3WgfzkopgwpAxKyVNbGbiItRC?=
 =?us-ascii?Q?/cTaLugS5tgbuUCr9IfcdRrKGm53b/xar8yHx1ttwBYdAaTop1Tem46UTB6Y?=
 =?us-ascii?Q?68HK7OHHSCmWgbkU0GxJaxmd5yMtepkaJ/H9fXvU5CNMcj+7gmgzBVBmeGTs?=
 =?us-ascii?Q?jP+JM6BZ7h+hs/Eo2IsFuhSG0ipTps3HRXu/Zubner7SvS1eiWTEJH0sCadm?=
 =?us-ascii?Q?+KEhVgJKAAXSRKx8t6gxTIzwz8H5xw7tUwB62D0VC4uxva3yn3G5oCGmD1mn?=
 =?us-ascii?Q?kqjsAyD8pBG91zmrmBFBYIci18aLV4/3NHHxapm5bUvqO7Kt77QtKT0MWM7Z?=
 =?us-ascii?Q?kjLryNs2COEJK3b+UluRg6pz04DDigGvgJoxad+YbwrRC90E22ckPYlMN08V?=
 =?us-ascii?Q?AIefXvbs9Di6JXUu6O0QDOkhPQ6fgid2ObjsGk8LYKKJNU9JBWmi7HTRBWCC?=
 =?us-ascii?Q?rvGhovO9uobpwpwmkaDvSFRz16ypLr3hy9gemkyWTUuskB6VBOdX8eXgqC18?=
 =?us-ascii?Q?hESNv2BGR1hkNv8hz5rE0sOWhtoh7yd4ZZ3D8FRdwPpupHl6stwtx2cuYDfQ?=
 =?us-ascii?Q?Y/8ph0LlsjEDeA11vWj3G2LQYtTmEld4XoHuXgeCVWpbYl/GnBcG0Jc8q06/?=
 =?us-ascii?Q?8hZgslsg1zl1mRpdWqk/JneHmUsxqatKBQZ548a4cZ43rl5ydwmlDt3yivBu?=
 =?us-ascii?Q?bJcJ5N7tqv3RrhjOQB9DYjPEUaUlpbs+o8bU8VdlqZmPkbqHcOAI4EPvchQv?=
 =?us-ascii?Q?2JkPZl66soKl+zx6OxuteJmbAQ4n6Su9ve5/qpQhohX0p7myj0pwm6pLDi1V?=
 =?us-ascii?Q?rGoud0c+ca+2kLquPdMZUFEGJS3aKuQDwD5oo/+8QAEYIH8R/uP5fwr5/LT3?=
 =?us-ascii?Q?KGMLAjjIFfYmpLfBS9UzO46MVEicFqJspUKUeTmIf1/FPaSa14qd1jSDQS6K?=
 =?us-ascii?Q?1sZ4zYvaaqPkZxCHebHus/Ck16YsiilqJmDhOX/H2FchUfH1yqAaVl0w73/o?=
 =?us-ascii?Q?z3J0jWcn0tZme2lssmQMymQqHGr4tbDhvdhboBWGBDQ20A/G+vsj?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d008db7-0946-4873-2328-08df52f986ab
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 17:59:38.3787 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ayp2X4v63ZdXXuUI1R46r7MLfrgNWCLBoj2qwzsGQGX+i6PhHjSWawANTnpA4rV1wUM4UHG09CAj23enakB48A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5824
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:48:27PM -0500, Boming Kong wrote:
> This commit implemented compile-time bitfield! overlapping check to avoid
> unintended overlaps between fields within a bitfield! and cause subtle
> driver bug.
> 
> This commit also introduce per-field #[allow_overlap] for user to
> opt-out overlap checks.
> 
> Updated nova-core's MMU ver2.rs PDE and PTE definition to adapt this new
> function.
> 
> As register! builds upon bitfield!, it inherits overlap checking without
> requiring changes to it's own implementation
> 
> Previous discussion: https://lore.kernel.org/rust-for-linux/20261130081359.158313-1-michaelkongboming@gmail.com/
> 
> Signed-off-by: Boming Kong <michaelkongboming@gmail.com>
> ---
> 
> Changes in v2:
> - Enable overlap checking by default.
> - Introduce per-field #[allow_overlap]
> - Update affected nova-core mmu v2 definitions and existing tests.
> - Drop the separate register! patch, as register! now inherits
>   overlap checking from bitfield!.
> 
> Note: overlapping fields without #[allow_overlap] would fail to compile
> as intended, but KUnit cannot reveal this case so I verified it
> manually. Is this acceptable or are there any preferred ways to test
> this scenario?
> 
>  drivers/gpu/nova-core/mm/pagetable/ver2.rs |  2 ++
>  rust/kernel/bitfield.rs                    | 38 ++++++++++++++++++++--
>  2 files changed, 38 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/nova-core/mm/pagetable/ver2.rs b/drivers/gpu/nova-core/mm/pagetable/ver2.rs
> index d7169a0fcf..59f6f40c88 100644
> --- a/drivers/gpu/nova-core/mm/pagetable/ver2.rs
> +++ b/drivers/gpu/nova-core/mm/pagetable/ver2.rs
> @@ -109,6 +109,7 @@ pub(in crate::mm) struct Pte(u64) {
>          /// Atomic operations disabled.
>          7:7     atomic_disable;
>          /// Frame number for system memory.
> +        #[allow_overlap]
>          53:8    frame_number_sys => Pfn;
>          /// Frame number for video memory.
>          32:8    frame_number_vid => Pfn;
> @@ -171,6 +172,7 @@ pub(in crate::mm) struct Pde(u64) {
>          /// Disable Address Translation Services.
>          5:5     no_ats;
>          /// Table frame number for system memory.
> +        #[allow_overlap]
>          53:8    table_frame_sys => Pfn;
>          /// Table frame number for video memory.
>          32:8    table_frame_vid => Pfn;

Unfortunately you ignored my comment in v1. Repeating it here.

This is not overlap, this is embedding, and it should not require any
annotation. If it's overlapping like 

           53:8    table_frame_sys => Pfn;
           32:0    table_frame_vid => Pfn;

then yes, it may need stricter rules.

> diff --git a/rust/kernel/bitfield.rs b/rust/kernel/bitfield.rs
> index 8d7d781753..fe67cfe9a4 100644
> --- a/rust/kernel/bitfield.rs
> +++ b/rust/kernel/bitfield.rs
> @@ -359,7 +359,7 @@ unsafe impl $crate::mem::AsReprMut for $name {}
>      // Definitions requiring knowledge of individual fields: private and public field accessors,
>      // and `Debug` implementation.
>      (@fields $vis:vis $name:ident $storage:ty {
> -        $($(#[doc = $doc:expr])* $hi:literal:$lo:literal $field:ident
> +        $($(#[$attr:ident $(= $doc:expr)?])* $hi:literal:$lo:literal $field:ident
>              $(?=> $try_into_type:ty)?
>              $(=> $into_type:ty)?
>          ;
> @@ -371,7 +371,7 @@ impl $name {
>          $(
>          $crate::bitfield!(@private_field_accessors $vis $name $storage : $hi:$lo $field);
>          $crate::bitfield!(
> -            @public_field_accessors $(#[doc = $doc])* $vis $name $storage : $hi:$lo $field
> +            @public_field_accessors $($(#[doc = $doc])?)* $vis $name $storage : $hi:$lo $field
>              $(?=> $try_into_type)?
>              $(=> $into_type)?
>          );
> @@ -379,6 +379,9 @@ impl $name {
>          }
>  
>          $crate::bitfield!(@debug $name { $($field;)* });
> +        $crate::bitfield!(@lohi_chk $name $storage {
> +            $($(#[$attr $(= $doc)?])* $field;)*
> +        });
>      };
>  
>      // Private field accessors working with the exact `Bounded` type for the field.
> @@ -540,6 +543,35 @@ const fn [<__with_ $field>](
>          );
>      };
>  
> +    (@allow_overlap doc = $doc:expr) => { false };
> +    (@allow_overlap allow_overlap) => { true };
> +
> +    (@lohi_chk $name:ident $storage:ty {
> +        $($(#[$attr:ident $(= $doc:expr)?])* $field:ident;)*
> +    }) => {
> +        ::kernel::macros::paste!(
> +        const _: () = {
> +            let masks: &[$storage] = &[
> +                $(if false $(|| $crate::bitfield!(@allow_overlap $attr $(= $doc)?))* {
> +                    0
> +                } else {
> +                    $name::[<$field:upper _MASK>]
> +                }),*
> +            ];
> +            let err_msg: &[&str] = &[
> +                $(concat!(stringify!($field), " overlaps a previous field")),*
> +            ];
> +            let mut used: $storage = 0;
> +            let mut i = 0;
> +            while i < masks.len() {
> +                ::core::assert!(used & masks[i] == 0, "{}", err_msg[i]);
> +                used |= masks[i];
> +                i += 1;
> +            }
> +        };
> +        );
> +    };
> +
>      // `Debug` implementation.
>      (@debug $name:ident { $($field:ident;)* }) => {
>          impl ::kernel::fmt::Debug for $name {
> @@ -637,6 +669,7 @@ struct TestU64(u64) {
>          struct TestU16(u16) {
>              15:8      field_15_8;
>              7:4       field_7_4; // Partial overlap with `field_5_4`.
> +            #[allow_overlap]
>              5:4       field_5_4 => Priority;
>              3:1       field_3_1;
>              0:0       field_0;
> @@ -645,6 +678,7 @@ struct TestU16(u16) {
>  
>      bitfield! {
>          struct TestU8(u8) {
> +            #[allow_overlap]
>              7:0       field_7_0; // Full byte overlap.
>              7:4       field_7_4;
>              3:2       field_3_2;
> -- 
> 2.56.1
