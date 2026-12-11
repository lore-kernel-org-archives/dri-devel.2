Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0A0606A6B6
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=l2cbDDJs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F4E410E83E;
	Fri, 11 Dec 2026 06:13:48 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011032.outbound.protection.outlook.com [52.101.57.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 977B310E83E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:13:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wrSl1/pt2N1bbE5QAOZ8yKRU4ZNd22Scft5KJM5WQ9qGyeQ4orN3uzs5L8A2Ne7Jv7/Jnk3rSDxGQbVQBezKrbtrBoCOjRTCpukAX8yKYAVr/5L5ERbCVmYay5jgjeLvrpC8rvvP5RSwyztjjg1WrL0HTx32eCrnI+QcrKip4ch2rD67B3AlF/KWmcb9qB5U+ObYsNVFCqxfRpPS/z0fBoVj5rAq4JpI2u+iWxQCl6vZco3c+aKpW5xLRVOCgKr94zIKxTWsKar4nFpTY6AWoy9grvlXnxmoghWSLgidsAwOBGJlGdBevr7WkctGdTT1EPTNU9szIu+wEa/VRkOJRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hdaOaBdwy4VymzhQST0dpIzz/b6u6O8A+ZUnapidndA=;
 b=WpKR1BM7Dd0BIXEOiWVTK053VnVbmaXoL/RE6WbqLWsttfvPlBTTeNx0ZQzbyhQ5YjHLutQ36ur5cEcbsMhjhhFTMOr+sDrj8I5+ifJRgoSmgIRbIcGemBpeRgm5lLz5g3u+S1Fsz44CWWFWIpqymTNbS++WvlQYYSqNaLTUTgFNOC7zAMVY+zdYoOowlJ36z8ScdrP1xTZjSj11vcQEnjBaj3JjsjtpFjTbaQoZP2jPGjhBDd8cOkV5Vnjg8SfMPy78snBT2waXe2TPO64n6CjE09BRB/kA+PuxAcliaquNax0W6Vu3LoA2y+M1ykKXbtOdg80tEwy7Jo1xCq2kTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hdaOaBdwy4VymzhQST0dpIzz/b6u6O8A+ZUnapidndA=;
 b=l2cbDDJsLM+uM4aYHWm3+mzk5exK6sg+CTM43lamu688Vsc1BolhHCt9IssjifYaYtj7pcy6m4/vBPql1FUOr37PPLsfVGtycQRSo4FmZL12QsFKezVcK61liITnMD400GM8l/3K8G0Oy4NoK4tYX1vcEEJ1RmFsAxza9dcIiUtCcK55JXfxDmIA5t6imE3UpQx+93IVnVDy6rcxXVnDW1SB0YrH7RcuhyhsW7N9Vvmed6Xd70aMXHSVRHwrHiOUA9ssaDcsOSSL3aLSUruuzDsD+RyNd4ADUVMiw738LUyYh99MwrOI9yS8Nx6W8/iUHnAv56uFZD/eRR0ENEMVew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by SACPR12MB048696.namprd12.prod.outlook.com (2603:10b6:806:542::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:13:38 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 06:13:38 +0000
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
Subject: Re: [PATCH v10 01/12] drm: Add MIPI DBI bus support for MIPI DBI Type
 A and B
Date: Fri, 11 Dec 2026 15:13:34 +0900
Message-ID: <8W52SEbfTjadIOR_NTDVMg@nvidia.com>
In-Reply-To: <20261208124141.181932-2-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
 <20261208124141.181932-2-clamor95@gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: TYCP286CA0266.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:455::19) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|SACPR12MB048696:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b495514-1882-49a0-db2c-08df574de50d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|366016|10070799003|1800799024|4143699003|6133799003|261021123027099003|261021135927099003|261021121427099003|11063799006|3023799007|261009223027099003|921020|18002099003|22082099003|261022113327099003|261102130727099003|56012099006|261102123227099003|261022115727099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8Gi4cwGj1WJvHQoVL6Mrl3tpYX+Lhu1SnU29IvuRE6txSYek4rIC4qyyGv7UhCFp5ZyO7pzsSCem7gpOTN8xhKAYfVBBDEPyxKspdwdSkaqYzYd5b+oD21WaCj1KbnXlCL65PW4Os15CZJ60uYZ/K3sYjisQB9hPJfs5fGDRa01y9R1kyB874sjumquWs1OYlcCyEup/R0PB1cOCpnTjCFvuio7QS9A/QyHF8pwPhtON0lnrsRN54lCr3ZbvXbjMeqHlIFUj5NFtnS2GbyUYj0jJVnB/x+N/klrCaWlY//fl4Ke7Q+98f5SUSoHw65pFBwBcBepNOc7cAUuDT0B6US61sCjX2TuMe/igOZ5KXfFhpXJigOg9VKgEaNxsfuov+vkBKCqIyROCygeSW5PIn/4f9Qx3U2lF5Lco5KxrbFs4GvVFyVuyduj/OyWqpjzK0VVMg51O1tVqSFv4TqocxbB8gXJayX3jXBBt/4vBJOJUXI2SG8qg+bysZ/UqMDmO1lS4NOu0XM9lU17uWO7nU8ZOlzanC0XOoXchqLbmp9OBbwsVhh6n1kHYbBN+wqP3F7gZ3V8rYFmkiv1DIowWRolrPaofMGZlilZ9KvGQRAQNghbTOUwd5wb7bTBwD4jScUuSm21Qc9a6n2zPzx1pbtVThf9zFvR/Vh3UNfOlfpoK4OfmeS0u9+fLoeMuyl+U9Q89M/ixXNYlBWq9mIGyMw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(366016)(10070799003)(1800799024)(4143699003)(6133799003)(261021123027099003)(261021135927099003)(261021121427099003)(11063799006)(3023799007)(261009223027099003)(921020)(18002099003)(22082099003)(261022113327099003)(261102130727099003)(56012099006)(261102123227099003)(261022115727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TEhoRk1KQkFxL0lIUnZPRUNIR0V6KzdPL0JySWQwN09qcGo3M0ZRcmpmWWZV?=
 =?utf-8?B?Z3FQSzlSMlBwT3Z6TGNaZEl3SytzRnk2WHVrbDUwbTVVV0ZsQXlqS0UwOTJB?=
 =?utf-8?B?V0pwb0RyVUJnc3FVeFZOMlFkSi9zU0UwZWFKOXVsWUJmcDQvR25RYmIvbmZq?=
 =?utf-8?B?YXZZYklSTDcyTWE5KzFrTWVyWFNFVERVRDNDbG5oV1RVRjNaMjlrK1Qyakl2?=
 =?utf-8?B?OEk0cVdJYURKdzVvRWc1NFlrVDJrWnNvOVN6UXI5UEpqNGVmU3VwdW1sQmd4?=
 =?utf-8?B?UmNMUUVWV3hCRzlnYWpWNVNiSkh3YXV0azVqUndoaUxrbHc3NUFNOE5ZSS9E?=
 =?utf-8?B?d0tSRkRXbW50WkhrNHBzSVdZcFA4MlovbDVuRi9XcVhBOFV4OXVQTUhhN09a?=
 =?utf-8?B?aU9jS0MvQ0lFUGttMmd4N1N4REQ1emUzeXRMaXp1amc2ZXFkbzVKWnB6czdP?=
 =?utf-8?B?VkdiOFZ2UlVOVC9MV2pQU0VPbFUxL2JTK1QxTnpjUldKNEwzK0NtNXV3Z2xC?=
 =?utf-8?B?N3NxUXloOWhlSlByTlRJSWhyRExaZkROY1ZuNmZUKy9mNllpMEo4STJPS2hq?=
 =?utf-8?B?SjVLbmh2ZEJsMUZ4Z09vSEZGakdOKzU2NEtVTWY1SndQMzFRQ0hUYU95aS8w?=
 =?utf-8?B?Z29aOGh6M0htS1JUeldQM21hWVZLSzhISkk4Y05menVNamRjZ1JuMkZBcFg0?=
 =?utf-8?B?eVRaNm9qeGZDckJkYU5CV3JWMU5TSkhXdktzU2c3YSt2QXM0aXpWbHU2b2ta?=
 =?utf-8?B?ZzdKa3ZHNmw3a0FuMDVGSWNDSzVqLzhrdHZUQ2IrajU1NzlMUGx5ZFdDV01L?=
 =?utf-8?B?cGUwYXVCY0xNa3FhamFhZE5UQjBCVlJrTHpPMkpWcWQ3U3EyeEdKRDd1Q2wx?=
 =?utf-8?B?SllZNTd2ZlNLbGRiajJkOTBwNFNHYjdEV1lhbEZGVE83UDBVaFFJd1VYR3hV?=
 =?utf-8?B?Q1k4MVNsTHhKL0hPTDdsZ0hCVkhvNUI5dlh6TE5VQWJ1Vm9PbXlDdHlIc28z?=
 =?utf-8?B?ZXBvdjZxMzg0eS9lelJMK0RuUmZpMnZFRlgzSnZYOW8zV1FLNklZTkx1QlEy?=
 =?utf-8?B?U0k3M05zd3F5WTlvSDlBOVJqWnJjZzVheVEzdWkxcllQMnJJVDNsTkI1RVhF?=
 =?utf-8?B?UnNpT3VEZEFOakJsc2VIdk5kWDNzUWx1YVlMdEUvSXFOZFpnV1RZcmo3V1Fx?=
 =?utf-8?B?c285YXFKUmNOQm5wUDIvS1llSmlOaVM3bVArMCt6WnlKeVhWUFpLMVRpUmtL?=
 =?utf-8?B?MHVkb3FuRkRIZmRSRDU2ZVFSc0RDTWhtbHBzZmNsVkVLVVBuQU9KK0xoZXp1?=
 =?utf-8?B?WkFWaGluLytXZW5OQlJsMXcvOVN4dm90eS82YjBEbnpVVnN5TXk4TjlPK0Vu?=
 =?utf-8?B?ZnJFMjBSdGczUFlXV3NNa0dsL1hNdXBwcU5TcWc4aEs2M0xXUEVuTjlERmRQ?=
 =?utf-8?B?dm5nbTU2RmErSEQ1TTVJOVpSTzNQTVFlU0U4NjFOdlNsWnB2bTBiMXVvL1BT?=
 =?utf-8?B?L2lOdWtwVWsvamJEZVlCY3FxRitHdm5uK3V4UlFhRXJscGFoS1pGclEyTCtx?=
 =?utf-8?B?QzB1dS8xZ3oxQUZxa0sxeWFJTzAzZjRtOWw4RVQvQythcVQ0YlpkNjhiQ25i?=
 =?utf-8?B?b0VFci9XWlN5M3RqZHVsaCtaaXBMcjBneWE2bWtkQVhaQ3p1aFRmMm9FdXpJ?=
 =?utf-8?B?VDNveGhnYzk0Ky8ycXdYS3UwWUJ4RUJtZnBtSjYvbEhpZndaZyt1cU5sS3Zh?=
 =?utf-8?B?aXZLQTJjajRKZG5sRW1RNERReUNyeDd0YkpycjhlaEoybzdyWkh6OVRzTms0?=
 =?utf-8?B?aHdFZlNDNGdWUktlRlc4UVltYndiaXV6STUxMmFQY0NYUDQ5a1h1K1pPdVRB?=
 =?utf-8?B?TTUxcWVBbnVselhTVFRUTVFxNG5jblhzaFVKd1E1Y1FHZFVQT28zVlNaQ3Jx?=
 =?utf-8?B?OG5hU0c4N0J3aWFEUGlxeTZzN3Q2bFdTbUNNczd5b01GM1JvQXczWnc2d3Ra?=
 =?utf-8?B?WTQ3Qm9HcEVwYktPYWExRGEwRzQxWCtNT3U5S2dYVlduZDdYbURjUlJIZzJI?=
 =?utf-8?B?R015TzBxYVBjQll5OUl1VFlDT0podFRMQnZ1azd3NlZhYzlveTdOd2F2YVI0?=
 =?utf-8?B?c2h4V3NCVmpxbXVDL0RIMStjZUVGbUNLeWwveHRkRFNrWW0wUGcyYmpDYjdC?=
 =?utf-8?B?N21Nc0E1M3ZqeWRPVXVNaFFyeHpCajg5bGo2bm85OXBGSFYrK1BJUjV0L0tL?=
 =?utf-8?B?VjFSUy85dldocnFUcytodHJQTEVwcld4NW5vaUw2NUNRVlkvUzBoVzFUZHVl?=
 =?utf-8?B?V2hEWVFjYXFTUkNUdXpDekJFSXkrUFE5SENBMFdXSkRBdUNnRWZ0eVFJQVUz?=
 =?utf-8?Q?BetaxtFEhAQ81i03Ek+9fKL0/h8mSpKMMov+lJvzZBgND?=
X-MS-Exchange-AntiSpam-MessageData-1: pmynYA7kCspzcg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b495514-1882-49a0-db2c-08df574de50d
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:13:37.8924 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IotAR3fdsdMSTDKz3tYhFuix0jarolh4SHzkZJzYwVSqrr8mHHDYVoC4Gz9vUna8HgyijmboaWsAzKizlPmBIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR12MB048696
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

On Tuesday, December 8, 2026 9:41=E2=80=AFPM Svyatoslav Ryhel wrote:
> The MIPI DBI bus allows modeling DBI hosts and peripherals using the Linu=
x
> driver model. DBI hosts are registered by their respective drivers. Durin=
g
> registration, DBI peripherals are created from the device tree nodes
> provided by the host.
>=20
> DBI hosts expose operations that can be used by peripheral drivers to
> access associated devices.
>=20
> This implementation adds support for MIPI DBI Type A and Type B only.
> Type C support existing in drm_mipi_dbi.c was not altered. The framework
> is modeled to closely resemble the existing MIPI DSI setup for seamless
> integration.
>=20
> Suggested-by: Mikko Perttunen <mperttunen@nvidia.com> # preliminary sketc=
h
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  drivers/gpu/drm/Makefile           |   2 +-
>  drivers/gpu/drm/drm_mipi_dbi_bus.c | 270 +++++++++++++++++++++++++++++
>  include/drm/drm_mipi_dbi_bus.h     | 148 ++++++++++++++++
>  3 files changed, 419 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/gpu/drm/drm_mipi_dbi_bus.c
>  create mode 100644 include/drm/drm_mipi_dbi_bus.h
>=20
> diff --git a/drivers/gpu/drm/Makefile b/drivers/gpu/drm/Makefile
> index 2c6bc093a923a..880f0dc930b85 100644
> --- a/drivers/gpu/drm/Makefile
> +++ b/drivers/gpu/drm/Makefile
> @@ -166,7 +166,7 @@ obj-$(CONFIG_DRM_KMS_HELPER) +=3D drm_kms_helper.o
> =20
>  obj-y			+=3D tests/
> =20
> -obj-$(CONFIG_DRM_MIPI_DBI) +=3D drm_mipi_dbi.o
> +obj-$(CONFIG_DRM_MIPI_DBI) +=3D drm_mipi_dbi.o drm_mipi_dbi_bus.o
>  obj-$(CONFIG_DRM_MIPI_DSI) +=3D drm_mipi_dsi.o
>  obj-y			+=3D arm/
>  obj-y			+=3D clients/
> diff --git a/drivers/gpu/drm/drm_mipi_dbi_bus.c b/drivers/gpu/drm/drm_mip=
i_dbi_bus.c
> new file mode 100644
> index 0000000000000..3362b5d4cd5a6
> --- /dev/null
> +++ b/drivers/gpu/drm/drm_mipi_dbi_bus.c
> @@ -0,0 +1,270 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * MIPI DBI devices with command transport through parallel interface
> + *
> + * Copyright 2026 Mikko Perttunen <mperttunen@nvidia.com>
> + * Copyright 2026 Svyatoslav Ryhel <clamor95@gmail.com>
> + */
> +
> +#include <linux/err.h>
> +#include <linux/init.h>
> +#include <linux/of.h>
> +#include <linux/of_device.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/slab.h>
> +
> +#include <drm/drm_mipi_dbi.h>
> +#include <drm/drm_mipi_dbi_bus.h>
> +
> +/**
> + * DOC: overview
> + *
> + * There are three MIPI DBI implementation types:
> + *
> + * A. Motorola 6800-type parallel bus
> + *
> + * B. Intel 8080-type parallel bus
> + *
> + * C. SPI-type with three options:
> + *
> + *    1. 9-bit with the Data/Command signal as the ninth bit
> + *    2. Same as above, except it is sent as 16 bits
> + *    3. 8-bit with the Data/Command signal as a separate D/CX pin
> + *
> + * This library provides a framework for MIPI Display Bus Interface (DBI=
)
> + * compatible display controllers using Type A and Type B. This
> + * implementation closely matches existing DSI framework behavior to
> + * allow seamless integration.
> + *
> + * Type C options 1 and 3 are covered by drm_mipi_dbi.c with
> + * mipi_dbi_spi_init().
> + */
> +
> +static int mipi_dbi_bus_probe(struct device *dev)
> +{
> +	struct mipi_dbi_driver *drv =3D to_mipi_dbi_driver(dev->driver);
> +	struct mipi_dbi_device *dbidev =3D to_mipi_dbi_device(dev);
> +
> +	if (!drv->probe)
> +		return 0;
> +
> +	return drv->probe(dbidev);
> +}
> +
> +static void mipi_dbi_bus_remove(struct device *dev)
> +{
> +	struct mipi_dbi_driver *drv =3D to_mipi_dbi_driver(dev->driver);
> +	struct mipi_dbi_device *dbidev =3D to_mipi_dbi_device(dev);
> +
> +	if (drv->remove)
> +		drv->remove(dbidev);
> +}
> +
> +static void mipi_dbi_bus_shutdown(struct device *dev)
> +{
> +	struct mipi_dbi_driver *drv =3D NULL;
> +	struct mipi_dbi_device *dbidev;
> +
> +	if (dev->driver) {
> +		drv =3D to_mipi_dbi_driver(dev->driver);
> +		dbidev =3D to_mipi_dbi_device(dev);

'dev' is always valid here, so no need to have the dbidev conversion in=20
the if -- for the cleanest result, I'd just do

	struct mipi_dbi_driver *drv =3D to_mipi_dbi_driver(dev->driver);
	struct mipi_dbi_device *dbidev =3D to_mipi_dbi_device(dev);

	if (drv && drv->shutdown)
		drv->shutdown(dbidev);

and for good measure add a NULL check in to_mipi_dbi_driver

	if (!driver)
		return NULL;

	return container_of(driver, struct mipi_dbi_driver, driver);

That's not technically required since the driver field is the first=20
field, but it'll prevent any damage if that happens not to be true at=20
some point.

However, the current version also works so either way

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>

> +	}
> +
> +	if (drv && drv->shutdown)
> +		drv->shutdown(dbidev);
> +}
> +
> +static const struct bus_type mipi_dbi_bus_type =3D {
> +	.name =3D "mipi-dbi",
> +	.match =3D of_driver_match_device,
> +	.uevent =3D of_device_uevent_modalias,
> +	.probe =3D mipi_dbi_bus_probe,
> +	.remove =3D mipi_dbi_bus_remove,
> +	.shutdown =3D mipi_dbi_bus_shutdown,
> +};
> +
> +static void mipi_dbi_device_release(struct device *dev)
> +{
> +	of_node_put(dev->of_node);
> +	kfree(to_mipi_dbi_device(dev));
> +}
> +
> +static void mipi_dbi_device_unregister(void *data)
> +{
> +	struct device *dev =3D data;
> +
> +	of_node_clear_flag(dev->of_node, OF_POPULATED);
> +	device_unregister(dev);
> +}
> +
> +/**
> + * devm_mipi_dbi_device_register() - create a managed peripheral MIPI DB=
I
> + *				     Type A or B device.
> + * @dev: device to tie the MIPI-DBI device lifetime to
> + * @host: DBI host to which this device is connected
> + * @np: device tree node associated with the panel MIPI DBI device
> + *
> + * This function is called by DBI host driver to create panel device.
> + * It automatically calls mipi_dbi_device_unregister() when @dev is
> + * unbound. It does not automatically free passed device node pointer,
> + * it must be put manually.
> + *
> + * Returns:
> + * A pointer to the newly created MIPI DBI device, or, an error pointer.
> + */
> +struct mipi_dbi_device *
> +devm_mipi_dbi_device_register(struct device *dev, struct mipi_dbi_host *=
host,
> +			      struct device_node *np)
> +{
> +	struct mipi_dbi_device *dbidev;
> +	int ret;
> +
> +	if (!host || !host->dev || !host->dbi || !host->dbi->command ||
> +	    !host->ops || !host->ops->attach || !host->ops->detach || !np)
> +		return ERR_PTR(-EINVAL);
> +
> +	if (!of_device_is_available(np))
> +		return ERR_PTR(-ENODEV);
> +
> +	dbidev =3D kzalloc_obj(*dbidev);
> +	if (!dbidev)
> +		return ERR_PTR(-ENOMEM);
> +
> +	if (of_node_test_and_set_flag(np, OF_POPULATED)) {
> +		kfree(dbidev);
> +		return ERR_PTR(-EBUSY);
> +	}
> +
> +	dbidev->host =3D host;
> +	dbidev->dbi =3D host->dbi;
> +	device_initialize(&dbidev->dev);
> +	dbidev->dev.parent =3D host->dev;
> +	dbidev->dev.bus =3D &mipi_dbi_bus_type;
> +	dbidev->dev.release =3D mipi_dbi_device_release;
> +	device_set_node(&dbidev->dev, of_fwnode_handle(of_node_get(np)));
> +
> +	ret =3D dev_set_name(&dbidev->dev, "%s:%s", dev_name(host->dev), np->fu=
ll_name);
> +	if (ret)
> +		goto put_device;
> +
> +	ret =3D device_add(&dbidev->dev);
> +	if (ret)
> +		goto put_device;
> +
> +	ret =3D devm_add_action_or_reset(dev, mipi_dbi_device_unregister,
> +				       &dbidev->dev);
> +	if (ret)
> +		return ERR_PTR(ret);
> +
> +	return dbidev;
> +
> +put_device:
> +	of_node_clear_flag(np, OF_POPULATED);
> +	put_device(&dbidev->dev);
> +	return ERR_PTR(ret);
> +}
> +EXPORT_SYMBOL_GPL(devm_mipi_dbi_device_register);
> +
> +static void mipi_dbi_detach(void *data)
> +{
> +	struct mipi_dbi_device *dbidev =3D data;
> +
> +	dbidev->host->ops->detach(dbidev->host, dbidev);
> +	dbidev->attached =3D false;
> +}
> +
> +/**
> + * devm_mipi_dbi_attach() - managed attach of peripheral DBI device to i=
ts MIPI
> + *			    DBI Type A or B devices.
> + * @dev: device to tie the MIPI-DBI device lifetime to
> + * @dbidev: DBI peripheral
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int devm_mipi_dbi_attach(struct device *dev, struct mipi_dbi_device *dbi=
dev)
> +{
> +	int ret;
> +
> +	if (dbidev->attached)
> +		return -EBUSY;
> +
> +	ret =3D dbidev->host->ops->attach(dbidev->host, dbidev);
> +	if (ret)
> +		return ret;
> +
> +	dbidev->attached =3D true;
> +	return devm_add_action_or_reset(dev, mipi_dbi_detach, dbidev);
> +}
> +EXPORT_SYMBOL_GPL(devm_mipi_dbi_attach);
> +
> +/**
> + * mipi_dbi_write_buffer_multi() - mipi_dbi_command() w/ accum_err but f=
or
> + *				   MIPI DBI Type A and B
> + * @ctx: context for multiple DBI transactions
> + * @cmd: command to be sent
> + * @data: buffer containing data to be transmitted
> + * @len: size of transmission buffer
> + *
> + * Acts like mipi_dbi_command() for MIPI DBI Type C but for Types A and =
B
> + * and deals with errors in a way that makes it convenient to make sever=
al
> + * calls in a row.
> + */
> +void mipi_dbi_write_buffer_multi(struct mipi_dbi_multi_context *ctx,
> +				 u8 cmd, const u8 *data, size_t len)
> +{
> +	struct mipi_dbi_device *dbidev =3D ctx->dbidev;
> +	struct device *dev =3D &dbidev->dev;
> +	int ret;
> +
> +	if (ctx->accum_err)
> +		return;
> +
> +	ret =3D mipi_dbi_command_stackbuf(dbidev->dbi, cmd, data, len);
> +	if (ret < 0) {
> +		ctx->accum_err =3D ret;
> +		dev_err(dev, "sending dcs data %*ph failed: %d\n",
> +			(int)len, data, ctx->accum_err);
> +	}
> +}
> +EXPORT_SYMBOL(mipi_dbi_write_buffer_multi);
> +
> +/**
> + * __mipi_dbi_driver_register() - register a driver for MIPI DBI Type A =
or B devices.
> + * @drv: DBI driver structure
> + * @owner: owner module
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int __mipi_dbi_driver_register(struct mipi_dbi_driver *drv, struct modul=
e *owner)
> +{
> +	drv->driver.bus =3D &mipi_dbi_bus_type;
> +	drv->driver.owner =3D owner;
> +
> +	return driver_register(&drv->driver);
> +}
> +EXPORT_SYMBOL_GPL(__mipi_dbi_driver_register);
> +
> +/**
> + * mipi_dbi_driver_unregister() - unregister a driver for MIPI DBI Type =
A or B devices.
> + * @drv: DBI driver structure
> + */
> +void mipi_dbi_driver_unregister(struct mipi_dbi_driver *drv)
> +{
> +	driver_unregister(&drv->driver);
> +}
> +EXPORT_SYMBOL_GPL(mipi_dbi_driver_unregister);
> +
> +static int __init mipi_dbi_bus_init(void)
> +{
> +	return bus_register(&mipi_dbi_bus_type);
> +}
> +subsys_initcall(mipi_dbi_bus_init);
> +
> +static void __exit mipi_dbi_bus_exit(void)
> +{
> +	bus_unregister(&mipi_dbi_bus_type);
> +}
> +module_exit(mipi_dbi_bus_exit);
> +
> +MODULE_DESCRIPTION("MIPI DBI devices with command transport through para=
llel interface");
> +MODULE_LICENSE("GPL");
> diff --git a/include/drm/drm_mipi_dbi_bus.h b/include/drm/drm_mipi_dbi_bu=
s.h
> new file mode 100644
> index 0000000000000..559793a31c0a1
> --- /dev/null
> +++ b/include/drm/drm_mipi_dbi_bus.h
> @@ -0,0 +1,148 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +/*
> + * MIPI DBI devices with command transport through parallel interface
> + *
> + * Copyright 2026 Mikko Perttunen <mperttunen@nvidia.com>
> + * Copyright 2026 Svyatoslav Ryhel <clamor95@gmail.com>
> + */
> +
> +#ifndef __DRM_MIPI_DBI_BUS_H__
> +#define __DRM_MIPI_DBI_BUS_H__
> +
> +#include <linux/device.h>
> +#include <linux/module.h>
> +
> +struct device_node;
> +struct mipi_dbi;
> +struct mipi_dbi_device;
> +struct mipi_dbi_host;
> +
> +/**
> + * struct mipi_dbi_host_ops - DBI bus operations for MIPI DBI Type A and=
 B.
> + * @attach: attach DBI device to DBI host
> + * @detach: detach DBI device from DBI host
> + */
> +struct mipi_dbi_host_ops {
> +	int (*attach)(struct mipi_dbi_host *host, struct mipi_dbi_device *dev);
> +	void (*detach)(struct mipi_dbi_host *host, struct mipi_dbi_device *dev)=
;
> +};
> +
> +/**
> + * struct mipi_dbi_host - DBI host device for MIPI DBI Type A and B.
> + * @dev: driver model device node for this DBI host
> + * @dbi: MIPI DBI interface
> + * @ops: DBI host operations
> + */
> +struct mipi_dbi_host {
> +	struct device *dev;
> +	struct mipi_dbi *dbi;
> +	const struct mipi_dbi_host_ops *ops;
> +};
> +
> +/**
> + * struct mipi_dbi_device - DBI peripheral device for MIPI DBI Type A an=
d B.
> + *			    This structure describes a peripheral DBI device,
> + *			    an endpoint for DCS commands and video data, and must
> + *			    be paired with a DBI host device for MIPI DBI Type A
> + *			    and B. This layout is built to closely resemble
> + *			    the DSI framework.
> + *
> + *			    If your device is MIPI DBI Type C (with an SPI
> + *			    control bus) and incorporates DBI within, you
> + *			    should use the mipi_dbi_dev structure and Type C
> + *			    framework from drm_mipi_dbi.c.
> + * @dev: driver model device node for this peripheral
> + * @dbi: MIPI DBI interface
> + * @host: DBI host for this peripheral
> + * @attached: the DBI device has been successfully attached
> + */
> +struct mipi_dbi_device {
> +	struct device dev;
> +	struct mipi_dbi *dbi;
> +	struct mipi_dbi_host *host;
> +	bool attached;
> +};
> +
> +/**
> + * struct mipi_dbi_multi_context - Context to call multiple MIPI DBI fun=
cs in a row
> + * @dbidev: Pointer to the peripheral MIPI DBI Type A and B device
> + * @accum_err: Storage for the accumulated error over the multiple calls
> + *	       Init to 0. If a function encounters an error then the error co=
de
> + *	       will be stored here. If you call a function and this points to=
 a
> + *	       non-zero value then the function will be a noop. This allows c=
alling
> + *	       a function many times in a row and just checking the error at =
the
> + *	       end to see if any of them failed.
> + */
> +
> +struct mipi_dbi_multi_context {
> +	struct mipi_dbi_device *dbidev;
> +	int accum_err;
> +};
> +
> +#define to_mipi_dbi_device(__dev)	container_of_const(__dev, struct mipi_=
dbi_device, dev)
> +
> +void mipi_dbi_write_buffer_multi(struct mipi_dbi_multi_context *ctx,
> +				 u8 cmd, const u8 *data, size_t len);
> +
> +/**
> + * mipi_dbi_write_seq_multi() - transmit a command with payload
> + *
> + * This macro will print errors for you and error handling is optimized =
for
> + * callers that call this multiple times in a row.
> + *
> + * @ctx: context for multiple DBI transactions
> + * @cmd: command to be sent
> + * @seq: buffer containing data to be transmitted
> + */
> +#define mipi_dbi_write_seq_multi(ctx, cmd, seq...)				\
> +	do {									\
> +		static const u8 d[] =3D { seq };					\
> +		mipi_dbi_write_buffer_multi(ctx, cmd, d, ARRAY_SIZE(d));	\
> +	} while (0)
> +
> +struct mipi_dbi_device *
> +devm_mipi_dbi_device_register(struct device *dev, struct mipi_dbi_host *=
host,
> +			      struct device_node *np);
> +int devm_mipi_dbi_attach(struct device *dev, struct mipi_dbi_device *dbi=
dev);
> +
> +/**
> + * struct mipi_dbi_driver - DBI driver for MIPI DBI Type A and B.
> + * @driver: device driver model driver
> + * @probe: callback for device binding
> + * @remove: callback for device unbinding
> + * @shutdown: called at shutdown time to quiesce the device
> + */
> +struct mipi_dbi_driver {
> +	struct device_driver driver;
> +	int (*probe)(struct mipi_dbi_device *dbi);
> +	void (*remove)(struct mipi_dbi_device *dbi);
> +	void (*shutdown)(struct mipi_dbi_device *dbi);
> +};
> +
> +static inline struct mipi_dbi_driver *
> +to_mipi_dbi_driver(struct device_driver *driver)
> +{
> +	return container_of(driver, struct mipi_dbi_driver, driver);
> +}
> +
> +static inline void *mipi_dbi_get_drvdata(const struct mipi_dbi_device *d=
bi)
> +{
> +	return dev_get_drvdata(&dbi->dev);
> +}
> +
> +static inline void mipi_dbi_set_drvdata(struct mipi_dbi_device *dbi, voi=
d *data)
> +{
> +	dev_set_drvdata(&dbi->dev, data);
> +}
> +
> +int __mipi_dbi_driver_register(struct mipi_dbi_driver *drv, struct modul=
e *owner);
> +void mipi_dbi_driver_unregister(struct mipi_dbi_driver *drv);
> +
> +#define mipi_dbi_driver_register(driver) \
> +	__mipi_dbi_driver_register(driver, THIS_MODULE)
> +
> +#define module_mipi_dbi_driver(__mipi_dbi_driver) \
> +	module_driver(__mipi_dbi_driver, mipi_dbi_driver_register, \
> +			mipi_dbi_driver_unregister)
> +
> +#endif /* __DRM_MIPI_DBI_BUS_H__ */
> --=20
> 2.53.0
>=20
>=20




