Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5C8606A327
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZcqVXdgx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B4EE10E8E9;
	Mon, 30 Nov 2026 02:23:45 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013031.outbound.protection.outlook.com
 [40.93.201.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECF3B10E8E9;
 Mon, 30 Nov 2026 02:23:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x5fbyLF93Yn/qa1Hv1ECBRnJeoj6tPO5+GoBsD4vMcoga6UTSUwL75nn4RXt4EQV8D/MCgqCk+SVZUWZ+FcYGdGNPI53gU+qJ+8bwryLj242/R321xbduJYK4ZTB6sLKK4zHQ75cOdHnMlNROvr1FPsSjNmZwpiITEOaGYK7WQvyqtCLeUzKn4Vd3Ou/NfShB6h9eM8VfvV2dDDyD/KuXH1vdp8wT7IAkHQDxBdioDIOyUfs04bL4JBh/isMCNoir4BKlHbC3OGt2abqu1Xs+B8xVFsbQMYXxXQf+XjruoOfd3S9wyYsuF578PVLrTLsNS5OiXWPbBNcX2YAtROP9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aD/T4Y50uhYLhddVjAi/7r385rIcvIKJeTkvRvAH3zM=;
 b=lPDvXwuW7G+Ssfk5ureyI4vcc7pU+U2izcMbWS33ZRzGsp0+gfiAqENwygCZi+nHnQc7MViy2l+ROq/zE/ObEM0bBLcseJrKrpDEd7jv6DytPumrH66nD2dEbvYahwr82tZqWKthyskkGI1NRNGL8wI7HdOWL981okKz00ECm+eadgVMLccLeJZ6yfz+n3sspIay9sPKgQ0efvn5kKhA99ojNw9kQbn39PMYjItrG99kbeT6inCtAVGglwCNN9H2ZzdVlTzZyx/26zPJgC1eI/M8rFEyKI5oTnSzY0dYmVgom+Vb+Pto6Jq2hy63wNKBZPn6E8m/FKf2ftR9Gw6lzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aD/T4Y50uhYLhddVjAi/7r385rIcvIKJeTkvRvAH3zM=;
 b=ZcqVXdgxs1kmPnpRvpNm9lDyRKO39mBk31j6BfBNyKg4VlGmv2cNHtrC36bcHCneO7a21NDThePfoe8ZOsdZMcteDjMZgWEmHRyV2zqNhltMsECvwEnc+lYmivGgTIO8R9pueJzoUsJWpR0V3T++sXc05Dk3ka1xEA2PFUn3Y+uKhFjPR0HPrbOAJgLW6XPOOXsRb1rzf9UYtHA+tCCnYKHELGJItVZ+iIufDE3sS1NCN1ByzCRWaiXN14dVKx1qejysybhyl+HIJA9eN19BVR4Dust46h0grhBHXCq37vEQycnX3ve5GODtLgAIMjIwuk1QXmpLX/bMMxUUOWg5eg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH0PR12MB7984.namprd12.prod.outlook.com (2603:10b6:510:26f::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 02:23:35 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:23:34 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 11:23:31 +0900
Message-Id: <DN86S7OSE9VO.VXVVB3VK5SL@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 04/11] gpu: nova-core: gsp: add the short name and
 GID to the GSP_INIT reply
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
 <20261130-nova-r000-staging-v2-4-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-4-afd079026a61@nvidia.com>
X-ClientProxiedBy: TY4P301CA0014.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:26f::18) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH0PR12MB7984:EE_
X-MS-Office365-Filtering-Correlation-Id: 00144eeb-c456-4101-927e-08df4e88ef4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261021121427099003|261022075727099003|261102123227099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: vFQEX6IHZ48FCf2aQvrn6BWRvSjrgYMjQ61L4K/w340Ukli6x8KKpQLEwe+SFLXj3kTBTijSgQq2Vl3y53g2610Q5IAJHdenosTLKrjuiALrBAIk8Kq8NQ2mcGoy8W8V1RBKoh9z1qBODsLlhnXxqn0I+O6on2k1/vDLQMX+cifBlo/vWS7qhGjneNW36uTY9pMEsaYhSCC1mn4S4fFhkQ3F+i7tCRBkOP/KIsPcjV0R5W4cwIyJH4QVxbGXTkFRFJtLKegF2Ff5yjcKxCaNbuDdVmpODXJ/Ckz3o9fDCosV2yUf/75igxk0tjIwDd/flThf3qLDtPkgouNm256wCN6damw928liD2RiiUp8hPm61zvPGSuP4oLglOko6id5j2RZnMGE+xOmSRnsHeuhOKvr5x+K6Pj1JsNOw8rbdvw5M3FchccuhrnFWPQqqXEwhQ+B347I+hrwOlkmPiU+WuUSNI3jO5WCtwWJGCnXuDgtYrwIsd9uIdceu/Ec4z5U3UBSkdRkXskutlXGfW3dVDV0nu74RVlhgvQoJk6yW9+tTmnCurSspIY+NXgmrp00AodTrkr7ZXFkn87ODC0gN704lHLy/VUq+ZVit5sHHYBgyFTzYwS8NRMio8Gc3NCoI05lAd2ON3a8vvkGYM5Xgw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c2NodVo4L2hVbXp3dGhHQ2hWYnYrZkExQjM5anF2RzAzSDkyQVZSSWhSR1k2?=
 =?utf-8?B?dlpleXdQMjlBK3BwVkdhTmk5N2hkd24yV1VNMlNWcS9CYlpuRVd0c1hxTnRz?=
 =?utf-8?B?c3dvYzNheW1DSkNnMW55REVWOFgzZTdMTjdJOFdUeWZnU3hnQU1VTk1UMXFq?=
 =?utf-8?B?UWJtL0RSMG1pNDI5cm9STXh4d1dxMXpKWkFKWDJLREs0WEs2RGVjM0QrT05p?=
 =?utf-8?B?Z1NsRFNjVld1UzdTbExYblMvNEZDb29CZkUvUlBoZ0JCNjlvVlZVVWpMNWJi?=
 =?utf-8?B?ZFd6UVFzV214UmlkUEZ4SmlUMS9DUEZubnZiakNrV1N0TU4rYTIxTlVVbW5B?=
 =?utf-8?B?Y0N0ZnM4SFBOc21LYk9lajVLdW45cFp4eFNkUGk1TWFGeGtUNDkzTDFjQkoz?=
 =?utf-8?B?dmFSSHZ3bm5OZVJLWDdTZEwvM21WU0laTGs1TmhVUWkxazNzNEc1ZDlGZkU0?=
 =?utf-8?B?aFc1eG11Mi9DK1Mwc05ZYmFhVkhYSk15K3UvNndubjFtUmZiZTU2SnA3TVdx?=
 =?utf-8?B?b1FlN2ZIYUpaYVQ1OUhLVW5iNUxsQy9pSVlHZ2lZeTZJby9Cd2tBSFRrWXRh?=
 =?utf-8?B?M1kzUnpPUTlZcHZnVGI2VGhWWVJmdWcrT294azZuT1p6bUJoWTNVVmdrSHo4?=
 =?utf-8?B?eUxJZ2JvTktLSFdMK2VTbmJUc3UwWEp3aGJsaStuamFneWV0ZGROZGQvWUJj?=
 =?utf-8?B?NGF1WXVMSThLYjJHN2dmV0thVi9JRDZKaU0ya3I1c0hnVGVxbzhWclFaeWJN?=
 =?utf-8?B?VEUvRlFTZHoyTm4rQk9MQWFacE8yV3A0WUhmdTloMmNUU1haWDFoV1MyWnZK?=
 =?utf-8?B?V20vK1FjbkhaeVhhTHdwV2pDYzB6TndjRFZJQXRlK3dwL0lVMlpvMnU3WFJr?=
 =?utf-8?B?VEZlUjNGL0xzRURyWEk1STIzdjI2TDlYUDNqMXFydjVVS25ZN1dWcERielMv?=
 =?utf-8?B?WklpeHN3czlVV3pyTGNXQTRiQitKVEs1TDBIZjUrU3Izb0RJVVZ6V1BPanBY?=
 =?utf-8?B?UzR3bnY1c2NmVVNzVytLSnNPT0g4SHJWR095QzhxbTBZRHdmM0pkRDdKd2pT?=
 =?utf-8?B?bCs4VjlNeElKcHZtT0pCbjI0R1hnd1lKZ3dubEN2dzZhc0w1OTl4c1NDQnZJ?=
 =?utf-8?B?WXBPSFBtajJ5TjFqb3JJZERySk9EM0ZHdzNyV1RmRkdwTnozK0oyLzlHRlJE?=
 =?utf-8?B?Y1I5Z3FDNEROQnpMb0xRdFZKcEV1cWY0TVJqUDQ3elRuSWJVNDlwb3VyRVBn?=
 =?utf-8?B?TmFKWGV3aXM5ejlCeFM4MnN6anptOGVmc29LeURJREg3Vy9pU3VRWEtwSFVM?=
 =?utf-8?B?Qmw1bjc0a2srMEp2Vm1mUU5hR3ovK1BrcVpNellmMW1IRG03V3hnQWdhR28y?=
 =?utf-8?B?OVBHcjNYRURPN0J4N1FRZlQvTVZ2Y3N5U0RqQWNXVUliQVNBbGRIamZ2bU9s?=
 =?utf-8?B?cURzOXJrWU9CV21VMmoxanZRUjlUbmd4Z2pJYXJaVEp0MEczQTgzZ09WMkxD?=
 =?utf-8?B?TzJaRDh2cHZkRzZkU2Zma3FuSmFZT3RkRkNQZEsxanQ5MFE5bCs5aUtNV3Jx?=
 =?utf-8?B?RHFCWEVseVNvTS9kd05Ba1dIbmpRNnZEV2hpMVVLT041dXJwMTJsN25UWWxX?=
 =?utf-8?B?OUhMcmVWbEREeEFYMWRBMy9UU3dpMnNyRTdtblluRFZpajZPclRSNk4vTW1Y?=
 =?utf-8?B?YUthTWpWZlQ3blFESnJ1UW14elZZelRmNUZoTFZUTTBMUHVaRE9nY0N5Tytj?=
 =?utf-8?B?NEI4SWVRWU5RQlhUZkp6ejV3R1BoSnkxd3RBejVhYXFzMHAwUUJJaWdpRnpn?=
 =?utf-8?B?eHpobVg3WUdEcEN4Z0NyblVndUZKQ3lqaFZRUiszeGpaUXZiN3FqeGVMMFBu?=
 =?utf-8?B?dFhPSjVJdXVFZXNCVmg2UDh2cHZzVVl0RUFlY1dIMlZKOENnOWJLSzNYdXBy?=
 =?utf-8?B?N2U3dGJyZGZWeGNPQ3VQMnRNVzRoa2c1NC9UVHdYMHViVXVKd2M4cS8zWkMz?=
 =?utf-8?B?MGJWLzUvd2t5WTl3Q25jeUVQNjBxUlNUMGZCR0VZS0dlM1ZBeHl5NklmYU9P?=
 =?utf-8?B?YjRwMG1WRE1KVFVLU0hnN1I4czU1QXdReU1rQnV0bGJaR2RzNm53VEY0a2Qv?=
 =?utf-8?B?MEFxRWp5UXljTHU5MGNvbFE2aWtKeFlPRXNFc01BZDVBTzJ5WnMwS1BvVWFr?=
 =?utf-8?B?c3Blc0tSaVAxb2hpS3M1RzZ1UlFzbXdJR2JVZjYxa0xzc1JTT2tJREJBSFMw?=
 =?utf-8?B?VWZjem0zSTViSGtKOHpWUUxVU0xya3hnN2RQcVVLelBvZzNWTjYza2JRbU43?=
 =?utf-8?B?QlNVYk83U2Q3bjBwSE5KUEZ2SExRT20vL2ltK0czbWpMNFRKUXdrcXFVYkZH?=
 =?utf-8?Q?1fvpi49739h0CxDk1tCPJmRc+54UbQQaNHEZDGk4FciIW?=
X-MS-Exchange-AntiSpam-MessageData-1: BvGz6srjPDzshg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00144eeb-c456-4101-927e-08df4e88ef4d
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:23:34.8978 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SaI2xcRgKQzvN6zd0G5U294Vp/jpcJ+tbIXG5cdylWtW8GyfnTOv7voIAW3M8LtLtXfyKZxvwnjjnH5ee4EUkA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7984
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 12:11 AM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> The static GPU configuration holds the short name of the GPU and the GPU
> identifier (GID). Nova-drm reports both to user space, and the r570
> static-info reply provides both.
>
> The r000 GSP-RM sends both in its reply to GSP_INIT, and nova-core's
> schema of that reply has no key for either.
>
> Add the two keys to the schema. Move the lengths of the names and of the
> identifier onto the static configuration type, so that the schema and
> the type share them.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
