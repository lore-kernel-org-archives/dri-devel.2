Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD82606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZJAx3xm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9DE5611223C;
	Wed,  9 Dec 2026 12:04:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B208D11223C
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 12:04:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 367B461860;
 Wed,  9 Dec 2026 12:04:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26D851F0092B;
 Wed,  9 Dec 2026 12:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796817887;
 bh=MJ1jucuF9fwzzZT1vOBGTg3jGXxVMIuDu7D1YzJsAEY=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=GZJAx3xmXrqj89r+5R2D1Ta7703nawy+bCejhot6GdO8fB+qV3qukUfI4f6196FR4
 cDkmjBeG4QGHccb4VEGn7kgWxm7qhgj3Qz24xMRmq0hGXTsqp6o87lQ6t+ahEUMlWx
 v9/YkZYDAnCvV8DAJ0Dg2rtYWhmfrucR/OxH04E6yrrs4d7Qt6X1b2U3AvGXcS04fm
 qRHbr5hECYEpeAOGvhiBjQO3J3GiUT8W9eorh+Sif47iIi2rBtUu/Gw+U2CZuMfmJ7
 QEEG/Bhg+siJoQejGM4687tTvshpe8rlOavQOlb96vmhrGRdetA3FbWQ//yGOdqvHj
 fjGm9Aa2dMf8w==
Message-ID: <b3b12130-717f-4b35-901f-a634fd6ec888@kernel.org>
Date: Wed, 9 Dec 2026 13:04:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm: panel-orientation-quirks: Add Chuwi MiniBook X
To: i@ijd.io, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ibrahim Burak Yorulmaz <iburaky.dev@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261209-minibook-x-v2-v2-1-6b7a1a93b69c@ijd.io>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261209-minibook-x-v2-v2-1-6b7a1a93b69c@ijd.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 9-Dec-26 10:15, Ian Dempsey via B4 Relay wrote:
> From: Ibrahim Burak Yorulmaz <iburaky.dev@gmail.com>
> 
> The Chuwi MiniBook X (CWI558) uses a tablet screen which is oriented
> incorrectly by default. This adds a DMI quirk to rotate the panel into
> the correct orientation.
> 
> The match also covers the MiniBook X U300 (2026), which reports the
> same DMI product name and uses the same 1200x1920 portrait panel,
> mounted the same way.
> 
> Signed-off-by: Ibrahim Burak Yorulmaz <iburaky.dev@gmail.com>
> Cc: stable@vger.kernel.org
> Tested-by: Ian Dempsey <i@ijd.io> # MiniBook X U300
> Signed-off-by: Ian Dempsey <i@ijd.io>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
> v2:
> - Use the drm: panel-orientation-quirks: subject prefix (v1 used
>   platform/x86:).
> - Mention that the match also covers the MiniBook X U300, and add a
>   Tested-by from that model: on 7.3.7 with this patch and no video= or
>   fbcon= parameters, DSI-1 reports "panel orientation: Right Side Up"
>   and the console and desktop come up upright.
> - Add Cc: stable.
> - Resent on Ibrahim's behalf, with his authorship kept.
> 
> v1: https://lore.kernel.org/all/20250708004739.9792-1-iburaky.dev@gmail.com/
> ---
>  drivers/gpu/drm/drm_panel_orientation_quirks.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/gpu/drm/drm_panel_orientation_quirks.c b/drivers/gpu/drm/drm_panel_orientation_quirks.c
> index 813a204cd..1b30f6669 100644
> --- a/drivers/gpu/drm/drm_panel_orientation_quirks.c
> +++ b/drivers/gpu/drm/drm_panel_orientation_quirks.c
> @@ -283,6 +283,12 @@ static const struct dmi_system_id orientation_data[] = {
>  		  DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Hi10 pro tablet"),
>  		},
>  		.driver_data = (void *)&lcd1200x1920_rightside_up,
> +	}, {	/* Chuwi MiniBook X (CWI558) */
> +		.matches = {
> +		  DMI_MATCH(DMI_SYS_VENDOR, "CHUWI"),
> +		  DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "MiniBook X"),
> +		},
> +		.driver_data = (void *)&lcd1200x1920_rightside_up,
>  	}, {	/* Dynabook K50 */
>  		.matches = {
>  		  DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dynabook Inc."),
> 
> ---
> base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
> change-id: 20261209-minibook-x-v2-39a218b13718
> 
> Best regards,
> --  
> Ian Dempsey <i@ijd.io>

