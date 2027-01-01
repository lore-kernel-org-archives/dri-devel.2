Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A7B606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 22:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=TBudKCw4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B972910E83B;
	Fri,  1 Jan 2027 22:22:26 +0000 (UTC)
Received: from out-85.mta0.migadu.com (out-85.mta0.migadu.com [91.218.175.85])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC68010EA3C
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 22:22:19 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=etCW1L0dksVl/f/QvuGWmFqBh5lG+TmZvEIZnAW0020=; 
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798842138; v=1; x=1799446938;
 b=TBudKCw49U2+2RirYWRrtg/k17QNPxuFAoJhFXhcATc1W9aLau8+0YfreA5hSHKX2nGePsNe
 fm81Ei3raUuQ4I+Q/N5IJqOuCi5jGjb//xxbsBPUKV+Ab2xv935KnIL3lW76UdTXg12WFjI6BoR
 zKQgps8V05LBQRnj57gIOBbpG9H9pX3w9j621nflNYgZcBOwJlnGWccTssvU4xd+/ndwfUTxd0k
 xtLKn4hwjz7wPiwFndKc1sNdS7v3GOeBFcO84UCV3diYfIvP0+unrXuqtFz/ShWVAv+kOn/f8+m
 Ty4ueu7fy37Jl5i/BqmJNLk6uIdxZvETtBnKEtnnPtINA==
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 82951ee9167faa88;
 Fri, 01 Jan 2027 22:21:15 +0000
X-Mizu-Trace-ID: 82951ee9167faa88
X-Migadu-Flow: FLOW_OUT
Message-ID: <30f08421-1998-4918-98fb-64b59c982b2d@packett.cool>
Date: Fri, 1 Jan 2027 19:21:04 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dsi: balance the PHY interface clock across
 runtime PM
To: crimson1984@foxmail.com, Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261230-drm-msm-dsi-phy-pm-v1-1-ae44dbc7e50b@foxmail.com>
Content-Language: en-US
From: Val Packett <val@packett.cool>
In-Reply-To: <20261230-drm-msm-dsi-phy-pm-v1-1-ae44dbc7e50b@foxmail.com>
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/30/26 9:27 AM, Sirius Crimson via B4 Relay wrote:
> From: Sirius Crimson <crimson1984@foxmail.com>
>
> The DSI PHY driver relies on pm_clk_suspend()/pm_clk_resume() to manage
> its "iface" clock. However, pm_clk gates the clock only with
> clk_disable() without unpreparing it, which keeps the display clock
> controller's MMCX power domain pinned even after the DSI PHY is runtime
> suspended. On Qualcomm SM8650 (tested on Xiaomi MIX Flip), this
> prevents MMCX from powering down when the displays are off.
>
> Manage the "iface" clock explicitly through devm_clk_get() and
> RUNTIME_PM_OPS() callbacks (wired via pm_ptr()) calling
> clk_prepare_enable() and clk_disable_unprepare(). Also hold a runtime
> PM reference around phy->cfg->ops.pll_init(phy) during probe so reading
> bootloader PLL state runs with the interface clock prepared and
> enabled.
> [..]

This was already fixed by:

5d803e181196 ("drm/msm/dsi: fix AHB clock staying enabled across suspend")


Thanks,
~val

