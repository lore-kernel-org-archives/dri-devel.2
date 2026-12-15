Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B28606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ehxFdfSm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21D8C10E160;
	Tue, 15 Dec 2026 18:08:24 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D082610E160
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:08:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797358096;
 bh=6DNvYy9noeTBo3J5eR1k2DdRW+F89q9wA3wg9YuStck=;
 h=Date:Subject:From:To:Cc:References:In-Reply-To:From;
 b=ehxFdfSm1G2K/P/9SXVxdO7tT9sGKDujdZWOlF3vOQf0KwdjeosD2ST6c1Fie4hdR
 IBq/TTwHUBU7VJxN72G96MDAmWAr5GVMgegZjC6VfkwlFTS2vDbxqvhRY5aM/EtT8b
 ivBukLcudBxZLfzmyHiYjLfrO5VVhcwN1x6z55dP4awIss5sWbAKnCItsRzRDk/VV3
 tE4UOMTJqvNqDq8DehTDWnVkk8qk6Wa4bjsVsrLfYu/s8QpbbAkF/hmM6Gp0/pPLLn
 6fVZhMgA7SRaFDdLoWRpV7e32+uqzH3fROpPlSYMYITNn2fNvOiGJqPGBglsSdQzOW
 LkrwJJUB/7YmQ==
Received: from [100.64.0.241] (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 01B2617E02FC;
 Tue, 15 Dec 2026 19:08:15 +0100 (CET)
Message-ID: <25a4b0d1-3e15-481a-bb94-9de6d1cc0e97@collabora.com>
Date: Tue, 15 Dec 2026 20:08:15 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 04/25] drm/display: hdmi-state-helper: Reject
 connectors lacking HDMI funcs
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
To: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>,
 Sam Ravnborg <sam@ravnborg.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
 <20261202-drm-conn-hdmi-cleanup-v2-4-ba7d32550ea4@collabora.com>
Content-Language: en-US
In-Reply-To: <20261202-drm-conn-hdmi-cleanup-v2-4-ba7d32550ea4@collabora.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

On 12/2/26 4:19 AM, Cristian Ciocaltea wrote:
> Connectors not initialized via drmm_connector_hdmi_init() may still end
> up in drm_atomic_helper_connector_hdmi_check(), e.g. when a driver
> reuses parts of the HDMI state helpers.  Such connectors used to fail
> gracefully: with max_bpc and supported_formats both zero,
> hdmi_compute_config() found no usable format/bpc combination and
> returned -EINVAL before hdmi_generate_infoframes() dereferenced
> hdmi.funcs.
> 
> Upcoming changes replace the max_bpc and supported_formats fields with
> drm_connector_hdmi_funcs counterparts, which would cause a NULL pointer
> dereference in hdmi_compute_config() for such connectors.  Preserve the
> existing behaviour by returning -EINVAL early when hdmi.funcs is not
> set, along with a debug message, instead of running the format/bpc
> computation only to have it fail with misleading messages.
> 
> While at it, fix an indentation issue in a later drm_dbg_kms() call.
> 
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
> ---
>  drivers/gpu/drm/display/drm_hdmi_state_helper.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> index c50cedc7fa65..37f4810db7c6 100644
> --- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> +++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> @@ -676,12 +676,18 @@ hdmi_compute_config(const struct drm_connector *connector,
>  		    struct drm_connector_state *conn_state,
>  		    const struct drm_display_mode *mode)
>  {
> -	unsigned int max_bpc = clamp_t(unsigned int,
> -				       conn_state->max_bpc,
> -				       8, connector->max_bpc);
>  	enum drm_output_color_format fmt;
> +	unsigned int max_bpc;
>  	int ret;
>  
> +	if (!connector->hdmi.funcs) {
> +		drm_dbg_kms(connector->dev, "Missing HDMI connector funcs.\n");
> +		return -EINVAL;
> +	}
> +
> +	max_bpc = clamp_t(unsigned int, conn_state->max_bpc,
> +			  8, connector->max_bpc);
> +
>  	if (conn_state->color_format != DRM_CONNECTOR_COLOR_FORMAT_AUTO) {
>  		switch (conn_state->color_format) {
>  		case DRM_CONNECTOR_COLOR_FORMAT_AUTO:
> @@ -701,7 +707,7 @@ hdmi_compute_config(const struct drm_connector *connector,
>  			break;
>  		default:
>  			drm_dbg_kms(connector->dev, "HDMI does not support color format '%d'.\n",
> -				conn_state->color_format);
> +				    conn_state->color_format);
>  			return -EINVAL;
>  		}

Just a kind reminder on this one, so that we can merge the first 20 patches of
the series.

I'll resend the remaining 5 patches once the commits mentioned in the cover
letter land in drm-misc-next, since they're required to get some of these tests
passing.

Thanks,
Cristian
