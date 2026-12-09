Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694BC606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 21:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=W8AqzOq2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C16B21126C5;
	Wed,  9 Dec 2026 21:23:37 +0000 (UTC)
X-Greylist: delayed 1802 seconds by postgrey-1.36 at gabe;
 Wed, 09 Dec 2026 21:23:31 UTC
Received: from mta0.migadu.com (out-29.mta0.migadu.com [91.218.175.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83AB11126C5
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 21:23:31 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=xlE3j/5XFReioUCP0fgg94PfeSb1zWdoKCrn3FblR1E=; 
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796851409; v=1; x=1797456209;
 b=W8AqzOq2i/YMX4flUZcmqWCACGHj6H1ADSKztKW7dB+QOmJgwhwqIQ0YDuJg/I7hUBehKu64
 4wyiELr6S+rwnNviOTc5r87gAimoZIN7i578BDE1KhexBnPMW2Gv3VSx4d5iYxNhAdvktZcLQ70
 lIbcp7Zvz436b5Rlg0SZ2W6kzxRETVwReAagOMe42L4Zm+IjmplDGeKeyylhMARNzzZtw1Uslgl
 SN9hSdAvzMa5NSRZhxwOyFDq7hZd0dKQMorlgqE6YtHtDhbRFJZAI/O3UfyGPCMhZXEiR8q+/II
 DaWydCDCFSdawkoeTK/8di54Jh9+vyYiKCs5tENxVAk5A==
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 21ecb9ce676c365b;
 Wed, 09 Dec 2026 20:47:22 +0000
X-Mizu-Trace-ID: 21ecb9ce676c365b
X-Migadu-Flow: FLOW_OUT
Message-ID: <e61c373b-c810-402d-9d22-3fb54769c47f@packett.cool>
Date: Wed, 9 Dec 2026 17:47:14 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/panel: Add atomic versions of panel ops
To: Zhongyuan Zhang <zhongyuan026@gmail.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 dri-devel@lists.freedesktop.org, ~postmarketos/upstreaming@lists.sr.ht,
 phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <fjrm77kea7efb3xpxsqajrki7uzlhvbtwfyjvgnhznt5pisjfj@tfkmlodkjpw6>
 <20261209200632.359421-1-zhongyuan026@gmail.com>
Content-Language: en-US
From: Val Packett <val@packett.cool>
In-Reply-To: <20261209200632.359421-1-zhongyuan026@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 5:06 PM, Zhongyuan Zhang wrote:

> Hi Val,
>
> I'm working on mainline support for the Xiaomi 13 Ultra (SM8550). Its panel
> is a 1440x3200 command mode AMOLED with DSC and a Novatek controller (the
> same f0 55 aa 52 08 page select as your NT37701), and it has the same kind
> of per-rate DCS sequences. So I have the same need for the mode in the panel
> ops: my local driver is a bridge only so that it can see the mode for
> 60/90/120 Hz.
>
> Are you planning a v2 along the lines Dmitry suggested (connector state
> instead of the CRTC, migrating the callers like 5ade071ba13e)? I'd be glad
> to test it on this panel, or to help with it if you are short on time.

Hi, so Dmitry already took it over :)

https://lore.kernel.org/all/20261008-panel-atomic-state-v1-0-b157fddb8de1@oss.qualcomm.com/

That's the "v2". My current WIP 
https://github.com/valpackett/linux-qclaptops is rebased on top of that.

> One more thing that may be worth keeping in mind for the design. The panel
> is LTPO, and msm already registers the self-refresh helper on every DPU CRTC
> (for eDP PSR). With my bridge driver marking the connector self-refresh
> aware and switching the controller to its idle refresh mode on the disable
> that enters self refresh (and back on the enable that leaves it), plus the
> DSI manager keeping the link up across it, the phone drops to idle refresh
> about a second after the screen goes still and comes back at 120 Hz on the
> next frame. On a still screen that is about 90 mA less (-25%) than staying
> at 120 Hz, with no visible artefacts. For drm_panel this would need the
> atomic ops to be told about self-refresh transitions for panels that ask
> for it, while panel_bridge skips the panel ops in self refresh today. It
> would be nice if the new ops left room for that.

I have also looked at making self-refresh work with DSI, just recently.

I've actually needed a few fixes inside of msm, it was a bit more than 
"just" marking the connector as SR aware.

I'll make sure to post an RFC series soon!


Thanks,
~val

