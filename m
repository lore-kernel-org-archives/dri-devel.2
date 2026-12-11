Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBEE606A331
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RJAi180P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24C2B10E34D;
	Fri, 11 Dec 2026 06:09:58 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010058.outbound.protection.outlook.com [52.101.46.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16B2010E34D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:09:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GxGAXw98WFDpvsQ8NHi3BlCSDFhPBcZeoRPkXP/0OfSvVjYgWbHLwH71f7TyUXh+Lku0gb/mTxp/Lu7hnQT0IX7hPNnrZ9mPRkLSXVEYVw4UltG25yt2buvWa3HeTKgn//s+l7DFHKq/AY0KDduiQEoGunIwjN7W0eIeeUU5b22SQ73vF2BWKC5jU8b26c9elYt3WOaehFRPINWQNMxankR5gl52cCl1Vz5AcRj88T0I4KEuvKYal3EdrDMBD/mq5lbaasIcnIfs1znetXmR1FmuQmHKbF3Zc14xqVK/2VnnJrdRq1+P+6hmdiewpBA2DSsyLGUpNjtQaMyhYV0dyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ETH24Yy9n6SSpDMB7FP9VGktY0PU+LVaDkKT0amg5Gk=;
 b=kUdqcpMMkKDHKl6IjXbio9sEp0+Yx9Jyt1cZ8T4pSOj8lUTIoRXX8bwEE4vxjT1pWV0iCIMIzFZXOoJ6X6u2mMLcEXdTaPp5AzkWLYb6oY77GoD+dc3+6tGqoB3yUGTafHtQOodGMYxsXzkykZqb8U09sY4VdgjLbtrD+hy4WnTg1d+IMZfHRZUHbmdaycTzvNgaCBAm5eWa0X+iemWBsYhMumkRtjlREbD6jOorYN8HoJkhCNqtNyF8isfpvlNNySeUOjq4+/hOFBhZHglNiYFMaXs91dl6njrooZlEeSZvqYyy2IjpyjPdK16+ggSIlMX935E0ddRTvkmhPvMWWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ETH24Yy9n6SSpDMB7FP9VGktY0PU+LVaDkKT0amg5Gk=;
 b=RJAi180PiPxWra7+GQNX7zvGGhmwDwj67aQ8AwXM8CGl9/srDJHvZSqon948t8xyiDr7iWzzB1dLslE7Elo8y1NKqTDG2t9xCcnJHJSq91Lc9xI2dag90i1W+0cH5epzJMSTCmHg4THhu6Tc5n+3fH/vOZrcS/Qi25KDn0eyuP9j/9TXParysS3ZLg4fWBmbBtr7zKpEXDv8MUMc4j08wc08tXslVx9rihH/CiTRpbrFXtrD5TBjUf2Dnu9OZ6utkaGyAV7nZb44dHp2tXddyWW1fhRMxqZ2CHB+NASdWbqWArTsHDxH1BXkCXDmvfB4ZOeWgTcjT6s75YUFa3d8vQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by MW3PR12MB4427.namprd12.prod.outlook.com (2603:10b6:303:52::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:09:43 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:09:43 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 11 Dec 2026 15:09:30 +0900
Subject: [PATCH v2 01/17] gpu: nova-core: gsp: nvkv: add const constructor
 for Key
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-r000-switch-v2-1-0b869dcbefec@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P286CA0068.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:371::9) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|MW3PR12MB4427:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a01c4ec-0b15-495a-596a-08df574d5903
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|7416014|1800799024|10070799003|18002099003|22082099003|10067099003|921020|56012099006|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: eG3aKJZTZqsayJkMc/I1rPnlJwC/E+PNeuBMp5W93s2XPoO2XJkmy4V3VG3OhJWaoRxxvFLm/Ukkqbkcd+08eUbr3RL1n5g0LNt+AdbPktbviMq/qrg9f7e0wSnBJHAmVTFYlNNsZYu+RmM5y1TqqJbdpGS4ZRKB917zVK6fDBMj+y9VMAXvzn82/Rp7N4B8nVk0VWMZjUAWt4TyNs+1OmLROJ48zcB3fQn9dNB2JXfY/Qvn2OKTY6TwopUXqq8bxlSdjLTWjvZChDeFexGsnS+AyBnbR7MjZYoWukVlTyhZjN/iC1QhiZvu0lMVZlc//0OPvwn+eBHFOEvKTuM8wVNHKL/nMZLfQNqxmwSVSeWBBQ5c/2HA7jZW28fRrBeJnFfoI3oZI1Gx3Ksu36wyu7jfFgSzyDtFZ1LKDgIyhA250YwxgReLDOQ7Std95msAEvKZ5GyO7zR8pem9e6qQyu5WPp1FF0AfoqDaQhj3RRx7buXpf6vwjQmv+yLZXWJcrGtqTbnJtlOg3ebopCTWc803PPUmRoDvPMfQuAXdBfNbp6BcPJbR5ipw82Kd4DF7xCOaA+L5tI8LP2R9pmBlWPeAVH0CadqeI2QtCBjUHfaAMsRNsnHm/47Mw0RCaEObv0aPLxRHpf5IngWPtQUzZT9SuVcjaCp0pquR1xr9nHK/QsCRZzTXnzQteP7x27OtuI6uEOl0fGMHPaHFpnKb/Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(10070799003)(18002099003)(22082099003)(10067099003)(921020)(56012099006)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S3htSlQxQUdwa3lkSlNUdW5BTkJPNWtvMi82bFlLMVp5Rm1uV2lnUkpCNlc3?=
 =?utf-8?B?c3AwU3NhTnZwNWlhWDdjOUNoUWppVXNnOVRETHJvL25yZWdrcDk1NW1LZWZD?=
 =?utf-8?B?ZnBDM3Fibmc4bG04RTZUWmxHR3JoVTJCWnVxWUpxNTgwdlJVeG5BaUNKTk5p?=
 =?utf-8?B?U0FpSW1vSlBMQVVWYkVvWEV3Mk5Da01QMDhUZDdxN1oxU0w2bTk0V1dDUjA3?=
 =?utf-8?B?TzVIVW5XdFduWU9ReE9DYnlERlZBV1BCZ2FENUhFa3RrdmNhUUhNZGltRito?=
 =?utf-8?B?OVZUN3djVEZoeFk1ZEFmOVlabGFMUTcxWW1MOHNjNFVpeFppNEI1YllkYXJo?=
 =?utf-8?B?cERVR3RDNlRuc1ljS2lzYVF5bUdjYklRdTQ4T3V3eGs4cUNjMHZ0M1BIN2ZE?=
 =?utf-8?B?VHNXRC80TnhPblk0VGZaT2JFUk9jNGUrWUV1SW91d2RRbG9mOG5PNmFKdnh6?=
 =?utf-8?B?a2kxcUZ0L3VLVWh6aDNLd0xxWUdLY3MzenAwcDNoZnZzSmlBM2Nybmd6QUMz?=
 =?utf-8?B?K0t0dVE4VEYvbmMyRFB0QlFiUS92aU82bE1CUlVFV0QrbTNYc2RKM0NkOWNJ?=
 =?utf-8?B?S3V0ditJRDliZjUydVRZRG91ZjlKKzg1VUo3Q2RxajVIc3U3RTk3bDhMY1FB?=
 =?utf-8?B?eEVOU2FZTy9qSmp0MkU1MmRCUW9YMkgvOUg0c2JvTWNleWNYWmI3NWJUcXlM?=
 =?utf-8?B?eU1Ia3UyZ1U1cW9DMHpOdVNnK2p0Z2xrRjdyajVOSmRMYlhRWDM3SzlpL3Q4?=
 =?utf-8?B?NE92eXRDN1hkQWt1c1YzbGNxT2lNbHZLOGlKUVVtcUltOXBrUitmY1VUNUt6?=
 =?utf-8?B?T1BjZUFlRVVDSUoxeFpQelN5YTNIdjFrRU9peGNKY1dVdDYzaEdDSjhMWm1F?=
 =?utf-8?B?dFZQUGl2N0h6d0xObXJuU0NQT0pBdUNka2ppNmRhQlBSODZXODhva0MxNitn?=
 =?utf-8?B?V3VZVGt0YVNiaWZhU3I3VTRic0R1L1cyT254OW5OUVUxK2RMSFVZTVJjZmZh?=
 =?utf-8?B?SjZJR3pTUllFMk5pbEZ3N2hXMnN4Tzh4amF4WjZUUnU1MStKVVM5Rlhlekgz?=
 =?utf-8?B?S2RnTThvTDl3SHUwUTBRcmUyYzAzeTQ4OE5mQ25aZHU1ZitRVE9oV2ZGUmlH?=
 =?utf-8?B?dnFjdXplM0E4RlRKNlJNekpqbHlIaVJ2ZGNYVThOejF6eWFRb1E0ZXdHQUhY?=
 =?utf-8?B?NDBad0kxR2poUWFpNDRDSVppbFhaQ2NpTDNRQkd5YXFJVW1WRDlMeVlxVjYr?=
 =?utf-8?B?MzhSZjY5Wmdwakh3US9rT3dsd3dlNEgzV3NlN2k0Y3Fva0VjQkl5K1lxR3JJ?=
 =?utf-8?B?UWZzc3pCTktEWWxENDhnSmtHZXk0K2c5aG9XdzBCY1h5SlBLckxPK1VsYnZm?=
 =?utf-8?B?U3ExTnYwRUtWTTdPekRCSTU3dEZudGszdzZ4TVRmRTJCemRjY3ppcXRwR0FI?=
 =?utf-8?B?NlkvMHhlN29jajdjcitiUElnU1JHaTBuN054c1pmcEVCczE0VUJDd1NVWGJH?=
 =?utf-8?B?b1I5aVFmd0xIaXNhcnF2TmZvMHdIMFlKb0YwWHVybEtJbi9RVHdsS01XLzJm?=
 =?utf-8?B?ZEdIWGVqdmI2dmNKeTJYeVRFL1RXU1lBbDJVaTVpdWZXdWdiTkVya1d4UWRw?=
 =?utf-8?B?Q29GSTRmdmRPTFhCT3ZFRUkrdEg5WVVDVFVxNUQwMko3UTVIYWo3SFpxY1dv?=
 =?utf-8?B?ZHY2WTBnS0dvQ3NTaXpKbVVtcmYrZnFIampUVVNYZ21sR3hqVXdSZlFhOGJl?=
 =?utf-8?B?NVk5bWttb3oyRzhJRGNrNWJ6dkdKdkhsMzNoZkxvS3pXeVhhaDg1WlR5d2hD?=
 =?utf-8?B?RG9JQzlvbUVidGZob05hY2pHNTZad1ZLWTBLdVRXTS90ZzhzUkQrTWVxcURS?=
 =?utf-8?B?aGgwbTZoVCtpK29VWXBpcnlzNmNDbGd4bi9OdDB1M2hMejg5aUdZU2NyaHpF?=
 =?utf-8?B?OG9Rd2tuQ1JoWHdudHQxOGdhWGtGRUhTZzJBdW5JNnhSRHBmWXhqRHNaM1Bo?=
 =?utf-8?B?NDl0cE8yT0N0dGZkanV2VWR4VzI5SDUrZm9GWHJ1MnVyYVJCNmtpZlBDZFpL?=
 =?utf-8?B?WnZ5S3MvY2V0V2kzNkUrRFlpZ1ZRdG9QUzNFYXFITUtmNEh3QzVJQzJhSGxu?=
 =?utf-8?B?R3RNdWlUVEhwMEw2cWcwb1ZYYzBKSkxTWEN5UW53dTk1eVFmOTRMZzc2aGhE?=
 =?utf-8?B?UEc0RURwWVJUOXhQRWwyb3ltMDVPU21wTlVRb1d6OUhkVjBMcXdDOEs5ek1E?=
 =?utf-8?B?ZzJiSTVVeE03bVNwSHlQYWY1MUhDbWYwUCtRenlmK3V3dTlmOWlZUmFGWS9J?=
 =?utf-8?B?TmJCdzRDSk9yMUZ4bjF5OU53Y0Z0MEtsRlhmRGE1SWhPQzR1VHhhcit3Zk56?=
 =?utf-8?Q?e4GKcjaHwSVa9LoU4kzlngTHRqV0G3KX7Iwu/hH+vyXVw?=
X-MS-Exchange-AntiSpam-MessageData-1: 5tMmpwsO6h1I/Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a01c4ec-0b15-495a-596a-08df574d5903
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:09:43.1273 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vDVPOnm6NoJrTGABfVZNjFnmfeTOv6wrt8Zgrzdu0n1m3wvatQGP7h5oJ+OUmKqgru8QC6MdHqsvWUHeyCp1WA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4427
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It is useful to be able to build keys as constants, which the `From`
implementation does not allow. Add a const `new` constructor and use it
where relevant.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/nvkv.rs | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/nvkv.rs b/drivers/gpu/nova-core/gsp/nvkv.rs
index f81a9e60d89c..5338ab323673 100644
--- a/drivers/gpu/nova-core/gsp/nvkv.rs
+++ b/drivers/gpu/nova-core/gsp/nvkv.rs
@@ -50,17 +50,22 @@ impl<T, const KEY_ID: KeyId, As> Key<T, KEY_ID, As> {
     /// The maximum size in bytes we allow to materialize on the stack while
     /// encoding or decoding a [`Key`]. This is checked at compile time.
     const MAX_STACK_SIZE: usize = 32;
+
+    /// Create a new [`Key`] from `value`.
+    pub(crate) const fn new(value: T) -> Self {
+        Self(value, PhantomData)
+    }
 }
 
 impl<T, const KEY_ID: KeyId, As> From<T> for Key<T, KEY_ID, As> {
     fn from(value: T) -> Self {
-        Self(value, PhantomData)
+        Self::new(value)
     }
 }
 
 impl<'a, T, const KEY_ID: KeyId, As, const N: usize> From<&'a [T; N]> for Key<&'a [T], KEY_ID, As> {
     fn from(value: &'a [T; N]) -> Self {
-        Self(&value[..], PhantomData)
+        Self::new(&value[..])
     }
 }
 
@@ -80,7 +85,7 @@ fn deref_mut(&mut self) -> &mut Self::Target {
 
 impl<T: Default, const KEY_ID: KeyId, As> Default for Key<T, KEY_ID, As> {
     fn default() -> Self {
-        Self(T::default(), PhantomData)
+        Self::new(T::default())
     }
 }
 

-- 
2.56.1

