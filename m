Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA15B606A327
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Xh1DN1wJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B4F410ED6B;
	Mon, 30 Nov 2026 02:34:34 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010012.outbound.protection.outlook.com [52.101.85.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E522C10ED6B;
 Mon, 30 Nov 2026 02:34:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KKPErw7wHSuQS3/FpFtspdv6EJDfJ4rgviHI0jxjr3go/ku/MsIU+yzA8OTrxfenuFZdfksLV7UC8Hrr9SMykuFfp1hX+qmephf6CzzngPHPkibBFi9W+FZ+nk6oKads1qiSgsUTaSx1QMiwMg3yntBu8dWWXwzpol1NhKSVzTxXsxuKGnkulwn/9XsxytJa/mAIW4Oe6mBJXQuHWN4c85OO8fyv1wOrrOBU1OYRwVMk511kYjZWPJgw9LmlYbQJTXALU28vopqG9JHRnlkF8/OEHr6R79/KyWrHnFyPeLpO5WhGAadXkuM2ka0E3Yyv1/a0KFGr3fwCIBUH+7QpfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yBmzJbUN9ZgtWd/SmSgTk7lcMOL8zo6x4CXkPZOjPOc=;
 b=nmYYCrlRMxWTU5S1cGTtfL7tYQtOcm7/EqAyYoba4ddY6wl7GWeicdTZaSDwi1L0yhnJjD+73MZgySBSXF//nblsbrBlRWdLSZ2z6ejD6akLgFiU0RZxX8Byzydg1xqtzyiXTHvyALCHZuiwwNLKtVPj/AhEcxfw03e/I9m/mUTXOwWpoE2YMS5LwskwffI+RC07cN0rtQHqCZPZxtNsQElCcS4xxp2SyMGaUvSab7UHbUA4PjXTOGvt9f+KiRNgg0WfT2TiAJCIEi8BH5jrD7sgzbtfJ/5WAryXVuChoe6uauCGrpU5TNjcNGutSXLK3iB/D5l4lxVhc/C7iEfcfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yBmzJbUN9ZgtWd/SmSgTk7lcMOL8zo6x4CXkPZOjPOc=;
 b=Xh1DN1wJBS9LDyTBhGNNfjvmwPwMtMHoCQDamaGEa32OaYryF6x7KlYhQ9BI9iAF7M2YkyOTYGSWwP9lIxsu8nQltZ4NqFCytOJr8ioFtaFqZ8iFwYGyLwc8vEYqAamWiXvV4nuIpfRq91crcFFfPXQhSrRS7my6uS4xEDW0P6/zkgdUbQ556+t65ySheP0zc6p6lAyT0DcCjrkgXADzDbCKXonlcyDu1sWu2RgtfWpPzms2bO5yRcg7pKmJLtf38ujCPwTqY9Oymfy+jmt9aaekzkadFe8IzCd2AY9R15yxATjsZAzH29EhjDA48ubKn5+MJ6269Nfqb/Ry/DtF+g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 EAYPR12MB999157.namprd12.prod.outlook.com (2603:10b6:303:2bf::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.14; Mon, 30 Nov
 2026 02:34:23 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:34:23 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 11:34:19 +0900
Message-Id: <DN870HGS40AM.2PY9W3H6UBX0Z@nvidia.com>
Subject: Re: [PATCH v2 10/11] gpu: nova-core: gsp: take all the msgq layout
 values from Cmdq in MsgqTxHeader::new()
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
 <20261130-nova-r000-staging-v2-10-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-10-afd079026a61@nvidia.com>
X-ClientProxiedBy: TY4P301CA0097.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37a::8) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|EAYPR12MB999157:EE_
X-MS-Office365-Filtering-Correlation-Id: 10af6ec3-1463-4c6f-cb3f-08df4e8a719c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|10070799003|376014|1800799024|11063799006|10067099003|4143699003|56012099006|22082099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: Jse6H452czH6Hlk1hlrUh0nrxVKYAn862a78T5JkXmV6jwDroOtxuTM6b1c1q6cIAeBc9bZsNyh6zlpUZX+vpwomONCpTwRbfNup8u+wYxcHGkA9tSTYvb879aksbmtwQH/PT7x4F8BtJMPBNwJBpv6hgiOnHskTShqh7RZOnEsFL8IoybiJZEQHZtYzp0Wag7CrTtS759eX6tbt2VL762wea0j20g8WyB52gPh33Uo4K/I7hX59lNm+h6DAlw7kN0+nvf8TZCiWWwire6khtH6P295odBtaXztZugyEZI572pU7lPLcFZfBhVeNczCABwAZrdx4mUfrF6erE9rElW6klI74S4jEi3iZF51QRXf/SiBo6eExfx02fUTuMi2uOqHmO1BaEbWcqbohqGwAx8YUNOsK/mwCol9RvWpAdKgwJ++ecVQ7cKENdukWL9vc+oAeEYZ0q4ZAmNYz/vdKryrJG3sym2GZZoRDTwphyzpwKIJZpN7BVIANn/FQYg1PDdm9smtUaEmMM1VkW6jmZ1xmKYFoMF+7Cc0An/tROfQvcFKkDOXC00C+k3R9DMz6kRtIIkSxoB2HYwRoioEdXXTAMkwT/RXIfQ3CwnOtJNxGx3XKII0vNolS8nXnguO/xpufcYKI/VhDK5SnY9YtyDJeOqgYr+nc7bBBqDkUrrQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(10070799003)(376014)(1800799024)(11063799006)(10067099003)(4143699003)(56012099006)(22082099003)(18002099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OTA0clpxWlYrMTZ3Z2hieVB0dC9NSERFNTd4a2ozZldZd3lxZjViV09IcEhI?=
 =?utf-8?B?YU1IM0Iyc1MxNVRSMTlEU0d6bHBucHVjUTZLQWN0VlYyODlHZ09TWDhkTkdE?=
 =?utf-8?B?U3RnQithMFNHcktWcms4SlZqOFVxL1R1QVVidW1pNVRYMUhKRmZEZW5SK1Qw?=
 =?utf-8?B?Vm1jUEUvdGhJcXZhNTAvZzRudkNyUUp3d3luY0Zzam5BRE9IZUpjbG1rOC9l?=
 =?utf-8?B?M0phUFUwQjB5NDZEazNobEZjc2JKcE5CSHlWWFBPTVhTT3c2QVppaHdMMjhQ?=
 =?utf-8?B?bWVTSzdjUXUrS3VaYnJyZ2pVUUVxd0xnZ2lFQTZhdC8yQVNDZ0VPTTZzVVYw?=
 =?utf-8?B?VElDYzV5RGhoNldrbVFwSjV2R0gxSTdBemFQT3pvZ0hTVmxreUxBU1JQbzRW?=
 =?utf-8?B?TExTdnFRQllQV1lxLy93MnAzTTlrbE1vYnNVVVpmK3BxMW5xTzA3YUpsL2lN?=
 =?utf-8?B?ZnVoR21hYTlNNUtnQjRVeTlESTZrMWxBZEM5R2RaYU0zSko0bGZuQitHWlVq?=
 =?utf-8?B?aVE0blRUNFlzSkZETWo0akM2dUdHRXpScDN0YkM4S1Y4eGdLV1J2RVVCK3oy?=
 =?utf-8?B?ZzVmN0lOSVRlUTBXYVpRY3A2a0d1NTJXZDhJbnhibDE2cHZpdTNadTVRcml1?=
 =?utf-8?B?NnlQZTVJQzZjQ3A3L1F3TytJMkR2eVF2ZDNBL05ncXRqSGlaMnNvSkVGSW1y?=
 =?utf-8?B?VTlzdjd1bk85akVYVzhqd1N0bjU0M2pSditjdTB3M0VEL21IaDd4OXVhenNv?=
 =?utf-8?B?U1lEMEMyTWNrdGtJUWxQb0xYWkF0YXVJUDZkZVZKUHlRYVBVSFJGQ1htdU0r?=
 =?utf-8?B?SkJBRGlCdXZZcFVTKzZ2eEROcC94ajRheWE4OE9TMTlFMGtQY3lWMFpSdDJx?=
 =?utf-8?B?UzBoV1BpdVhvd0E4dUdDMlhWZTIyeTUvbjBlUTl3dkxJcW1FbFpGM1ZuaEtR?=
 =?utf-8?B?YllUNTRudEozSEl6ZWFBUmVRU2p6bWtmV0tYMkp0ZlJmcWI2R3FmZ2plZlVV?=
 =?utf-8?B?bEVBcmFFeHpPM0xCdGNyamxuaXp3WlVVemljVHk3Z2x1UnZwWk04ZjVHaEZE?=
 =?utf-8?B?R2JpMVZYNGg0YWRnU1JjMC9JRFQ5d29NNGFSbyt3cHp1UVM4ZkJXWUF1ME5L?=
 =?utf-8?B?TWlwS05wMFRacXJ6M0hBbTBxQU1rd0d4dDlkanN5aWFnNTdnMlN4UEp0Z0t1?=
 =?utf-8?B?Q2NIMVF4RFdXM3BlUmp3bzJBK3pZdWw1aDR0OHlnanMzSWZEUFMvZlNwZ2pU?=
 =?utf-8?B?clNtMjhMVllsWmFXMGhCSXJ4ME8yS05ZQ1V2THJ5V1FTS3VGamQ4MGNwZUgy?=
 =?utf-8?B?amJhd2pWK3BRS3FiUWVOa3g1NXpZU0tXanpyVUlFWjgvdm9idW1VdVpLL1pI?=
 =?utf-8?B?NjMyTm9tY2I5RnJoY0k4QXVXTU5ESlV0UGNqR1BTWGo4ZXI3YnVENlJUK2cv?=
 =?utf-8?B?aXRBbTA2TzFORG9oRUZSTGxCZmVBZVpKRVVkcnhFOGpnYklEMzR5YkpOdG1y?=
 =?utf-8?B?N0hqMXRieU1uR1lrVFBGVStYclM0aWlES3pYZTBwb2V0UmNEU3ZoRzM3bEdw?=
 =?utf-8?B?YmNOZ1c4WkRYdHZNRGJ4Z0hTRmZveE1qak9UYnZWR1AvUzN1WU45OTMwMDl3?=
 =?utf-8?B?aHFLQWVhL1ZvbG5tU0ZoNVRkSTBXNS91TXY0Y3FZL2wzN2txMUlYbzNPVUtV?=
 =?utf-8?B?VVZFVzUzejlkd2IvcFZkeksvMnowZCs0UWswcUVRSGdMYldDWk91eVNOemI1?=
 =?utf-8?B?TFNSWlAvcG5ZUldNRjVVTXhzdWVVZ2tYME1xNWpoOHE4QzE5bFg4MTNEMUhr?=
 =?utf-8?B?eTBtcURTSjVzODVZU2xDejhOS3pFaHJDZkN1SFpYa0QrbUpJeFZYNkwzQXp0?=
 =?utf-8?B?LzNSejl5Q0JtWGN5OFZLcjFuUi8ydDNqa3RydnJ4Umc4ZVgxWEVVWWVubDJq?=
 =?utf-8?B?ZkdFRE1IdE5aRnVoMmtJb0pqMnJGa2dPQ2liNHkwM1J0RTl4U0JRUWE0UDh0?=
 =?utf-8?B?ek0rOGpzQjJERGZmQmRhNThvQXRWNnh3L0ZDWHNHWmZQcjFCOFF0K3FNRFNK?=
 =?utf-8?B?ZHEwdTJRQkQvWWphbTJWZ1UvZVlGMmJzZlpnT3ZEK3VFZU5OTUJ2cW9icFRs?=
 =?utf-8?B?OGduenNURkNUOGY2aHh3RnIxWm8wanZtcnRuRktGdW1ack9LcEMwWGoya3lV?=
 =?utf-8?B?dUlHWkFkUjFpRWdjOHA3YklrTnRVTTNSZVo3TStyakx3eXJMNU8xK0dKb3ZN?=
 =?utf-8?B?bnRyNjdwVndjWTE0UUxITnpUbXRwOXNHVDUrUGZ1YStQdTExZlhaMDY3ek9s?=
 =?utf-8?B?dmZSMUNKMXlwQnp3OU1qZXp6Njc3bUdIaWp6My84c3pCSW45VlZLb1lPY2pR?=
 =?utf-8?Q?v49dbz0luyxdcCVgU1yZB2eLNwIuwAFulAx1G9t87AAna?=
X-MS-Exchange-AntiSpam-MessageData-1: bs0WpVKTaYpgaQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 10af6ec3-1463-4c6f-cb3f-08df4e8a719c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:34:22.9788 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ot4p42E0ga1VbgLpt2PWKuj+TLn2RbXARdH21fiI4idcfMEdQSx/oi0QznhQe6L4LMZbw+gzxu9GziKp6hYVEQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR12MB999157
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
> The queue size, RX header offset and slot count are layout constants
> just like the entry offset, so stop passing them as parameters.
>
> No functional change.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

