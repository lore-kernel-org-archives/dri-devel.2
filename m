Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBBD606A327
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EcapdBJe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34E1A10FA0F;
	Tue,  1 Dec 2026 15:27:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3062E10FA19;
 Tue,  1 Dec 2026 15:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796138822; x=1827674822;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=Ral8+riPpVLyC64tNl3rFB0/tJ7Q6Dq56apMiaovB8Q=;
 b=EcapdBJeKuSccHGIkR3IPdphlQc6ElW6HQaMBE/sZJLY9fwrS2xip4ce
 0u2S9VudljtjPtGuV9Ne+A/8pOugjynQcFpj/lV8czDD2munLYAi1xVFy
 FXGa7M1JMC3/smzRY3INzy++WZBJvJ+MjLhmu8Zmv0Yk5Kczwltqmhceq
 93vDG/LbLiltsZJuuAUsH9IoEU5pjvv2Wn9zHuqft/9k3sOIzAraYaaQx
 SgSiaxKKXJYNMSr9do49ZQLAKTe2TV4Aae8P7ZB7q2cd+69Wq/csFypn8
 3CTwHgvsK5oGQEBpx7UAw654BJxS70Iv5vQSQOC+surKTbZExr8VAlooP w==;
X-CSE-ConnectionGUID: uP5VmPwSTmW8yzVgL352qg==
X-CSE-MsgGUID: H/1+xV3yRD+JDL0S1VVicQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5094410"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5094410"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:27:00 -0800
X-CSE-ConnectionGUID: 9QsUEFxfRm2CGN3ZWRcskA==
X-CSE-MsgGUID: 6R80Fp4oSoe/gqReTjSXtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13113532"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.223])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:26:56 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Tzung-Bi Shih <tzungbi@kernel.org>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, Joonas Lahtinen
 <joonas.lahtinen@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, tzungbi@kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] drm/i915/hdcp: Call drm_connector_list_iter_end() on
 early return
In-Reply-To: <20261201085340.1471343-1-tzungbi@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261201085340.1471343-1-tzungbi@kernel.org>
Date: Tue, 01 Dec 2026 17:26:53 +0200
Message-ID: <a40e6d2684bc7095e8970084d0a49ad8f600e4ce@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026, Tzung-Bi Shih <tzungbi@kernel.org> wrote:
> Commit 9284ab3b6e77 ("drm/i915/hdcp: check streams[] bounds before
> overflow") moved the data->k bounds check in
> intel_hdcp_required_content_stream() into the loop, returning -EINVAL
> directly without calling drm_connector_list_iter_end() to release held
> resources.
>
> Call drm_connector_list_iter_end() before returning -EINVAL.
>
> Fixes: 9284ab3b6e77 ("drm/i915/hdcp: check streams[] bounds before overflow")
> Cc: stable@vger.kernel.org

Fixes: bbb15a6b042d ("drm/i915/hdcp: check streams[] bounds before overflow")
Reviewed-by: Jani Nikula <jani.nikula@intel.com>

> Signed-off-by: Tzung-Bi Shih <tzungbi@kernel.org>
> ---
>  drivers/gpu/drm/i915/display/intel_hdcp.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/i915/display/intel_hdcp.c
> index dad0c854e4fa..2c1ce65e7f9a 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdcp.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
> @@ -145,8 +145,10 @@ intel_hdcp_required_content_stream(struct intel_atomic_state *state,
>  		if (!new_conn_state || !new_conn_state->crtc)
>  			continue;
>  
> -		if (drm_WARN_ON(display->drm, data->k >= INTEL_NUM_PIPES(display)))
> +		if (drm_WARN_ON(display->drm, data->k >= INTEL_NUM_PIPES(display))) {
> +			drm_connector_list_iter_end(&conn_iter);

I dislike calling this within the loop, but *shrug*, there's no clean
alternative, really.

>  			return -EINVAL;
> +		}
>  
>  		data->streams[data->k].stream_id =
>  			intel_conn_to_vcpi(state, connector);

-- 
Jani Nikula, Intel
