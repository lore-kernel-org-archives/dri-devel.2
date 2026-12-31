Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6801F606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 16:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DFWrbWdM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A755710E0A9;
	Thu, 31 Dec 2026 16:50:58 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A0CE10E0A9
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798735849;
 bh=N4yOLsdj7TDup9X+QHM/8HshfC5Q/oTAMVasJoyqkvE=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=DFWrbWdMYRJ/h+bMHoP24hee3AZ12paROTVpiYSY+lFU5ZZIM914PW0LC4JFeuELV
 ZLqzYYb6HEUy0Yr3/Jo4kkj78MU6lEKceRNq/qBi1OvEyZe3fUZXeHmr7lWDivfLsw
 6WHrpDxzd2IM8edKumV10tr+yfbYXv3RddjIKo8FYYKbiZFyNMinvxNw8DqoE83VU2
 zozANFpyWAYfxogmHJgY0QtwvxSSN01B5z8ICYL4ZB9LrK4Hw0zfzAvyJnvunQz7up
 nmakh50LJrO/FMXQCnRdAt7PLxDNe2QqxFCiADLFgt+OKlorL7OEBs8sS4OBIMVkiM
 bi6ws5e2ty6WQ==
Received: from [100.64.0.241] (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 1051917E0479;
 Thu, 31 Dec 2026 17:50:49 +0100 (CET)
Message-ID: <c8fa0d43-fdb1-4745-bf2f-952105a427ae@collabora.com>
Date: Thu, 31 Dec 2026 18:50:48 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/27] drm/display: hdmi-state-helper: Support HDMI 2.1
 FRL mode validation
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
Cc: Helge Deller <deller@gmx.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Sandy Huang <hjc@rock-chips.com>,
 Heiko Stuebner <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 kernel@collabora.com, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
 <20261226080445.59967-1-pavone.lawyer@gmail.com>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261226080445.59967-1-pavone.lawyer@gmail.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Francesco,

On 12/26/26 10:04 AM, Francesco Saverio Pavone wrote:
> Hi Cristian,
> 
> On 2026-12-23, Cristian Ciocaltea wrote:
>> +	return hdmi_frl_config_from_bandwidth(frl_gbps,
>> +					      &conn_state->hdmi.frl_rate_per_lane,
>> +					      &conn_state->hdmi.frl_lanes);
> 
> These two can change while the mode, the bpc and the format stay the
> same, for example when a new EDID moves a mode from TMDS to FRL.
> drm_atomic_helper_connector_hdmi_check() doesn't compare them, so there
> is no modeset and the link keeps its old setup. sashiko reported this as
> well [1][2].
> 
> I carry this on top of your branch. Feel free to fold it in:
> 
> @@ int drm_atomic_helper_connector_hdmi_check(struct drm_connector *connector,
>  	if (old_conn_state->hdmi.broadcast_rgb != new_conn_state->hdmi.broadcast_rgb ||
>  	    old_conn_state->hdmi.output_bpc != new_conn_state->hdmi.output_bpc ||
> -	    old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format) {
> +	    old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format ||
> +	    old_conn_state->hdmi.frl_rate_per_lane != new_conn_state->hdmi.frl_rate_per_lane ||
> +	    old_conn_state->hdmi.frl_lanes != new_conn_state->hdmi.frl_lanes) {
> 
> This comes from reading the code. I run with the change, but I haven't
> tested that EDID switch by itself.

The FRL config in the connector state is only the initial target for link
training, while the trained rate is tracked separately.  A sink swap resets its
SCDC FRL_Rate/Scrambling_Enable, which drm_connector_hdmi_sync_scdc() detects on
reconnect and forces a full modeset via drm_atomic_helper_reset_crtc(),
recomputing the FRL config from the new EDID.  

Hence, the scenario above should already be covered for any mode that requires
scrambling or FRL.  However, there are additional (mostly theoretical) use cases
which are not properly handled.  I've yet to dig into all the Sashiko findings,
so we might eventually need to extend the atomic check, among other things.

Cristian
