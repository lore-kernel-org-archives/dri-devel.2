Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159BD606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 04:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mH2n9KJ7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CBE910E2BF;
	Tue,  8 Dec 2026 04:58:22 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011037.outbound.protection.outlook.com [52.101.52.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 443A210E134
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 04:58:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JAzXjXe5p06fq5rOoo9Helnysh4mZgXM9bJlTmJ9tAl+380vvaoM55UkHxZFiJXiPqfxLug8hr0YNEpfsrP4SjqEDrvNjegoRO8bFQA6/H7hNMPFvkK4kjM+kmNpWaA+8UlgzNmQkyqDjnToVQpyPEm0gkJTCMWO2S8g47XQT2RvTI173ZiIYkzfG8hO45XwyP7rLXav1qxM/NzU03A/z+g7JJUwevg8sw7G27lnLVq2jz2SHVej41eeRVpBLiF+VMGbyXW9MRyHl5ZkmCbuQXxte8D0mvsQfg6qO31w6HmCEVx99evzhTedHbKjldCMn3ERQ1U2N1lUIRQIQL2VYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T7i+unr3W7oYXfTAACe7zqjJzGGFDEcaEio+RzCG4RQ=;
 b=gK98bVhl+/jK6ZZjCwnN2oIHyveB7Xi7rQoRZa4BTnLu0HkpErqbwgm5OQkXbB6OwWw6/Lell3pA/VpE2xV7xbaUP3MHXaYZjfuS/iCeZqj71LEDnBJYwhP3V+PsLFllkljyhyIb9UYjP+3sPCIAHh+bE6oJ4O990ubGw0SOuII/SXS/CyBjxXAedNnfrP1zjEZBHUvVviOKeXGdtVLqZAOSYOUXsi3/GWU5AxshGiB/hcrjvNd1xUB2czpel0qCNXOSKv5zqE2gIbT0mMYDETmV9v2KhajMxojDLCKO6m3lfTUbTZOn+QV2vi/QMDBA0+LitlvVWY84WC0ohCKY/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T7i+unr3W7oYXfTAACe7zqjJzGGFDEcaEio+RzCG4RQ=;
 b=mH2n9KJ7daPVMGzvzUItF/43ZUPhf7yJoHnJH92f2rAUuhBzZGgu9/Z/Aiwb1JBNjD+bUKcdsbPiPnUvTDTFlnESaLinxt4Pacg6cNhoeF4kbbzE4Utmqrxc8+xRMj9Yo6vSjJpKBDVEMNOLPaGe8ueDBgOMFYh7hz0gt311x4zxOonwRa9GdCbjBUE++4a9u7ee7tdiQsci/IDyxWyegeWaphzwFCzgpAw7Lu+hWjrxOMjmbx+Vmvi2/S/8v4pGeQjcns+MNkvYY8gE2mBMYOi0I7aCTTyBALYFVpiESaZp1X3bVkW5yoTGtzflVropHx/g02OSEy0Ty+NFRAjh1A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by MW4PR12MB6921.namprd12.prod.outlook.com (2603:10b6:303:208::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 04:58:09 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 04:58:09 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Svyatoslav Ryhel <clamor95@gmail.com>, devicetree@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org,
 Svyatoslav Ryhel <clamor95@gmail.com>
Subject: Re: [PATCH v9 02/13] drm/panel: panel-hitachi-tx10d07vm0baa: Convert
 to use MIPI DBI bus
Date: Tue, 08 Dec 2026 13:58:04 +0900
Message-ID: <Ry8tt2kWQ2KnlZpyDL0HJw@nvidia.com>
In-Reply-To: <20261130114155.72920-3-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
 <20261130114155.72920-3-clamor95@gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: OS0P286CA0029.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:9d::16) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|MW4PR12MB6921:EE_
X-MS-Office365-Filtering-Correlation-Id: 40cf6a7f-2046-4e85-ab1f-08df54e7da42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|23010399003|366016|7416014|376014|18002099003|22082099003|921020|10067099003|56012099006|260925021911599003|260925021311599003|260925022911599003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022113327099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: fo6udrerSggwscGlkOhex+mmAStemqCq5lUPVqeY+tcG29soaFEy5axBoAf+d1cnWomU8ExLyvEfPFZutxKxbnlSruSEU1h+0zCeioWFRuTUGwl1V1LNufbplN8PtCjYJOlCUuyXs8EoiT0wm8FAmWoOaqS/yPjDBYzE2i1/wU5JxqLpuztyKEMQLen5kwUMal7IDYkpNpd4B00XRIIBfGrwvBZxlimS5cIuQAq8kELF7BAAi3lTlhHvQxqII6mEX6DM5p1bw03Mg1nRwbj5AB8m5mldlHYY/M4Z/OMUjVdU1r17Bxcw6VzIS2R6WTy/VkbACJIn7/uAUFQbIHLMzrz+ybtotqaB8tszu+510z5nZWBInDsexyz+mIx+pUJeMIohUlPFVV5jaHXB+Ft0Ol71Nw1s2aBfygZYK+cMrUup6lL1nps3XFaAbJF1t0UKJfosTh/8ZfaDbWQsZUghtooj3ApByZ3pJQKxhgrlxNsghvF0jRRpz5exXod7Mh8Pw2rYr5MTq/CRXTmKQ8phEKIJSWuDVCFYJVKzx8SSWlnglkt2ofAcCwgY29gzH17dXAJ3g36RiB6EVbmIfuLDZp+Dli2Fz/dNrJRZaNnVrer04JI1Gxhg5x7tUHcN6CL+IrS+3CFfajcYBN3mjuOhpbLEhc6vwye2OR9+oKkWcuImIZsa8LLWDlPSmmtzGJpieQW5zPDm0bn5rNBC6GMSvw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RWdSL1U3cFVrTVZMZ3FqWGVQRkMxUG9kNU1XbVZJdlYwM29RdWhCWFYwU3gr?=
 =?utf-8?B?aVFyb1NLVVFPSnBRR2hRU1BmOHhmY1Q1Nm5obUhuTExVa3J1YVc0bTBzZW9x?=
 =?utf-8?B?WVZ2MUx3QnN1MGdRa0tXMEtwQWx0Uzhab1hDc3hBWlF5eWcwNHB6S2RmK21B?=
 =?utf-8?B?WE1pTDZnZ2N6RGkySEJvcmlJNlprcGxhTVdVdlVLeldHNlI2YkxOTFVqQWc3?=
 =?utf-8?B?bUZEVWZEVXphYkRTUzk0MmFuV05kOXVVTmNJbCt5WDFKYzR5NzlRUW9GUkVI?=
 =?utf-8?B?OFBQSzJJbnVxR3V2QVY4ZkVrdHh2SEc0NmlwUUoxSjlvVjBuMElzVXVOQkFz?=
 =?utf-8?B?Y1Faa0lZc0l6bkdYRVpKY1lDUjZaTnVwVndCSy8wTHhoSCtIUG8yQUI3M2li?=
 =?utf-8?B?OUQzc2Y4MW1yaFg5bzNBNW9ieEl4b0E5a0kvem9Hb1QxbjVwZDdNVXlaL1BW?=
 =?utf-8?B?aytLVVJDTTZVVll3emRzdFJ2VjZpVnRoNEhOK1JXa0pNb0w2RGtRMlcrN2Q0?=
 =?utf-8?B?c3dWWWRjbktHY1VJUzhqSUpzYzFIWnh1dmY3U2p6ckU5VmdFb3NWblJiUUlv?=
 =?utf-8?B?TU11SC90WVVHc2lEd2JQWlo1WjJ0ZjhrMzM2R3g5aWVPbTBjZkFnaURCRG9U?=
 =?utf-8?B?VXNkSEc2VE1jeTR6REY4SmZyU05CZ1ppQ3MzVFNlSUV6Y2FoT29SMVJJems1?=
 =?utf-8?B?VzZRNG52YzhJWTA5OEFKTnpnWWpPc2d3N05RbEFiTVZZWFdZWWhNR0lpNEJG?=
 =?utf-8?B?Y0NKWUowN3l6ZVd3UUIzc3poZFRXdVA1WmVQUjBCN3VVak5PN3hzSXZkS3d2?=
 =?utf-8?B?UkEzTzI0bDR0L3Q5Y3hXVnJ3Vk5VQUl6a01XTDhFN01EaWltOW96VTNsVXkr?=
 =?utf-8?B?RHFRZjd6MEgwbU8xUFlseHJ6TE9ZTWdncW5ITkhVeXRtZTJKN0NWd0hFUTh6?=
 =?utf-8?B?aXhPakZPK0VGYVd1M2UzV0x3MjVUU1cxV1FNbVFJcUZwTi82bWMvKy9GQnNt?=
 =?utf-8?B?cHVHajNiaHJwb2M3bFY2K0lNNlZsTm0wcC9qKzVSODJGYis4VE5KczMvZE5J?=
 =?utf-8?B?MjZSeHlQUVEzN2lsMWt3WVFoWU5aZXI0cjNnekh4RHE0SGFhd1JScHM4dFRI?=
 =?utf-8?B?WEVrK1RjenAxYWczZjdBVmp2UnNTS2oyUThtVkR2NHUrVWk5cElydDhkS1R6?=
 =?utf-8?B?VnlzV1gveUJPOTJra2UvZVpyZmVUREg4MCtIRHpXQ0pCNVVwVHRSR3BtWklx?=
 =?utf-8?B?d3QzNzlNVUZtVzdzR1lybXo2bDJCc2V1OWIrNFpkcVpycjAvdS9FanZaR2VX?=
 =?utf-8?B?am5yR3NrNmJrVjUyWGIyMVozMUFScW80STVra0pBK1Z2d2hKZjR5RllEbk1p?=
 =?utf-8?B?YzJzNldYMXlpanJCYVFzc2YwQ0FNR3dBZmh0Ylo1bEo2bmNlSndnN2w2UXhz?=
 =?utf-8?B?VUNGUFZiU1JHRDlzWjlqbkFiYWE1RW1lMDhCbjFqZllvamNobHI1V0xSOC9W?=
 =?utf-8?B?UUNQdGtsWGVhZjNubDloRmFuWjcyOVlXWWpEemJmbnhmRlNoZDRNWXFSdTNv?=
 =?utf-8?B?Y2NONlFSTTdmQi9MVlNIN0xNT2VjYTFjQ0xoZHpNV0NYT2VDbkY2VmJhOHph?=
 =?utf-8?B?L1BOWlJVbU83dVk1b01wV0NMVHNQWGtGamlBeTJXTzVFVGE3bVNMQThyNHFr?=
 =?utf-8?B?aDd1S2wrSktKM3RvSUZvb2cxd1FydG9qdG9wZzh0VVRhSTF1c09rUVdnVGNn?=
 =?utf-8?B?bmtSZisvWXI1ajVCRm1rWnI0c2s2VFFVczZNc2ZxYkhOQjgxZmZLeGJBVDdy?=
 =?utf-8?B?MjBzVnRyMXRJaHJqYUo2NlU2QmR0UDJ0WFIyNXRhcXMvTzBySzhzU204ay9l?=
 =?utf-8?B?QjV3QWJUaElqZTBtR2NwOG42Z1YraU8xUWJPdkhHT001UTF1dGNHS0N3ZnJM?=
 =?utf-8?B?MjBYWUVPVkJyb0NjK0IxSEo2UytZSmNNcXV2Y1FnSWRiRFFhaUJEblhzWWhL?=
 =?utf-8?B?bmU3cFhuc1RUQ2wrSVVKMHA5UUtwZ1VEY1V6OW1FN0xaQ0VlTVNjNnRVTTVV?=
 =?utf-8?B?a0FHcGtITlhhaUgwVlhqcytBd0sxS3N1Q3Z3VUNWaktDSVlmR1hqVVdVYmhV?=
 =?utf-8?B?L2Jmd01Gazc2WEtYc3dBejhua3hJY040S2Q2R3FIaFovSDNyZzh5d0FubWNH?=
 =?utf-8?B?T3FzZjAxbjNkbXBrV25Pd2REaVFlQ1pITkZlSEVBYk8yY2g2WU80UkxiT3NC?=
 =?utf-8?B?bTFqa0hLd1ZNN3k5aGIxd1kyRjlWdlN3aFhaMk1WYnIwd1JXSDNFUjRNcjZz?=
 =?utf-8?B?MERzTkdVaVRzRFJBSitDR283U1puRHdaOENBMzNxK3dTT3FzRVRHOGVtSjB6?=
 =?utf-8?Q?jbhZHC6m0ZuptJHdYuSRP6tvuys1SwFxu7a2XZG8bmMHa?=
X-MS-Exchange-AntiSpam-MessageData-1: RTcq5oRQ/1qigw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 40cf6a7f-2046-4e85-ab1f-08df54e7da42
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 04:58:09.0132 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9YFyUlMvqK17/GvgVSIL0XnVNFSs/P5Gfa4Ew8RcC0h2+ZzhurpXA2cCMLoTNsLfogM1slCul1JI4H84sMEvRA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6921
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Monday, November 30, 2026 8:41=E2=80=AFPM Svyatoslav Ryhel wrote:
> Switch from a generic platform driver to a dedicated MIPI DBI Type B
> driver.
>=20
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  .../drm/panel/panel-hitachi-tx10d07vm0baa.c   | 32 ++++++++-----------
>  1 file changed, 14 insertions(+), 18 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c b/driver=
s/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> index 83c2af1be9755..8c17132728807 100644
> --- a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> +++ b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> @@ -6,16 +6,14 @@
>  #include <linux/gpio/consumer.h>
>  #include <linux/media-bus-format.h>
>  #include <linux/module.h>
> -#include <linux/of_platform.h>
> -#include <linux/platform_device.h>
> -#include <linux/property.h>
> +#include <linux/of.h>
>  #include <linux/regulator/consumer.h>
> =20
>  #include <video/mipi_display.h>
> =20
>  #include <drm/drm_mipi_dbi.h>
> +#include <drm/drm_mipi_dbi_bus.h>
>  #include <drm/drm_modes.h>
> -#include <drm/drm_of.h>
>  #include <drm/drm_panel.h>
>  #include <drm/drm_probe_helper.h>
> =20
> @@ -25,7 +23,7 @@ static const struct regulator_bulk_data hitachi_tx10d07=
vm0baa_supplies[] =3D {
> =20
>  struct hitachi_tx10d07vm0baa {
>  	struct drm_panel panel;
> -	struct mipi_dbi *dbi;
> +	struct mipi_dbi_device *dbidev;
> =20
>  	struct regulator_bulk_data *supplies;
>  	struct gpio_desc *reset_gpio;
> @@ -40,9 +38,10 @@ static inline struct hitachi_tx10d07vm0baa *to_hitachi=
_tx10d07vm0baa(struct drm_
>  ({ \
>  	const u8 d[] =3D { seq }; \
>  	struct drm_panel *panel =3D &(priv)->panel; \
> +	struct mipi_dbi_device *dbidev =3D (priv)->dbidev; \
>  	struct device *dev =3D panel->dev; \
>  	int ret; \
> -	ret =3D mipi_dbi_command_stackbuf((priv)->dbi, cmd, d, ARRAY_SIZE(d)); =
\
> +	ret =3D mipi_dbi_command_stackbuf((dbidev)->dbi, cmd, d, ARRAY_SIZE(d))=
; \
>  	if (ret) \
>  		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret,=
 cmd); \
>  	ret; \
> @@ -54,10 +53,6 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm_pa=
nel *panel)
>  	struct device *dev =3D panel->dev;
>  	int ret;
> =20
> -	priv->dbi =3D dev_get_drvdata(dev->parent);
> -	if (!priv->dbi)
> -		return -ENODEV;
> -
>  	gpiod_set_value_cansleep(priv->reset_gpio, 1);
> =20
>  	ret =3D regulator_bulk_enable(ARRAY_SIZE(hitachi_tx10d07vm0baa_supplies=
), priv->supplies);
> @@ -73,7 +68,7 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm_pan=
el *panel)
>  	usleep_range(10000, 11000);
> =20
>  	return 0;
> -};
> +}
> =20
>  static int hitachi_tx10d07vm0baa_enable(struct drm_panel *panel)
>  {
> @@ -243,9 +238,9 @@ static const struct drm_panel_funcs hitachi_tx10d07vm=
0baa_panel_funcs =3D {
>  	.get_modes =3D hitachi_tx10d07vm0baa_get_modes,
>  };
> =20
> -static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
> +static int hitachi_tx10d07vm0baa_probe(struct mipi_dbi_device *dbidev)
>  {
> -	struct device *dev =3D &pdev->dev;
> +	struct device *dev =3D &dbidev->dev;
>  	struct hitachi_tx10d07vm0baa *priv;
>  	int ret;
> =20
> @@ -264,6 +259,9 @@ static int hitachi_tx10d07vm0baa_probe(struct platfor=
m_device *pdev)
>  		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
>  				     "Failed to get reset gpio\n");
> =20
> +	priv->dbidev =3D dbidev;
> +	mipi_dbi_set_drvdata(dbidev, priv);
> +
>  	ret =3D drm_panel_of_backlight(&priv->panel);
>  	if (ret)
>  		return dev_err_probe(dev, ret, "Failed to get backlight\n");
> @@ -272,9 +270,7 @@ static int hitachi_tx10d07vm0baa_probe(struct platfor=
m_device *pdev)
>  	if (ret)
>  		return dev_err_probe(dev, ret, "Failed to add panel\n");
> =20
> -	platform_set_drvdata(pdev, priv);
> -
> -	return 0;
> +	return devm_mipi_dbi_attach(dev, dbidev);
>  }
> =20
>  static const struct of_device_id hitachi_tx10d07vm0baa_of_match[] =3D {
> @@ -283,14 +279,14 @@ static const struct of_device_id hitachi_tx10d07vm0=
baa_of_match[] =3D {
>  };
>  MODULE_DEVICE_TABLE(of, hitachi_tx10d07vm0baa_of_match);
> =20
> -static struct platform_driver hitachi_tx10d07vm0baa_driver =3D {
> +static struct mipi_dbi_driver hitachi_tx10d07vm0baa_driver =3D {
>  	.driver =3D {
>  		.name =3D "panel-hitachi-tx10d07vm0baa",
>  		.of_match_table =3D hitachi_tx10d07vm0baa_of_match,
>  	},
>  	.probe =3D hitachi_tx10d07vm0baa_probe,
>  };
> -module_platform_driver(hitachi_tx10d07vm0baa_driver);
> +module_mipi_dbi_driver(hitachi_tx10d07vm0baa_driver);
> =20
>  MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
>  MODULE_DESCRIPTION("HITACHI TX10D07VM0BAA MIPI DBI Type B panel driver")=
;
> --=20
> 2.53.0
>=20
>=20

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>



