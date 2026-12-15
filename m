Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956FE606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxIbiQOn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E58AA11217A;
	Tue, 15 Dec 2026 18:15:30 +0000 (UTC)
Received: from mail-ej2-f7.google.com (mail-ej2-f7.google.com [74.125.228.135])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCAE211217A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:15:24 +0000 (UTC)
Received: by mail-ej2-f7.google.com with SMTP id
 a640c23a62f3a-c54db0eb538so15855766b.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358523; cv=none;
 d=google.com; s=arc-20260327;
 b=mvDmAXczMGJuD7zdqHXSbJKObyWuK1xB/QmqhnEOSdOIO3RUndDQIHYTSt9yyfoIUX
 D+XOO5MZrU+gMTP/RLJV9LRdTKXOwqm0q4a8Ho4wwRcotAGdcOvjMdvbZ3mI7PfrpQzr
 vhqcKWI2WVDru2Kt/h3cPjiRZZ9oiFiNxVBqxS4a0VWV8n885pwUSbsibkIgAoI3T46m
 vclIFQkmsgw7+qr1keCBliIGjh79CEJZ6shjN0pp/MSUJvF1BHzfaZkpfV/E87UEo/Zh
 N3YTHwacZ43ufQNVXINaFqAukeWOUMgIEOzOl5wtE9WGgEnhezODVGe18crinXGQMntg
 4YZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=hh1LXqT6ZrBP5GdGEg3ioSOurEpqdWySPd3fNbENhos=;
 fh=TDZjIH7a0CfKutwYRIvazgM8/o+nqGIaCf4B0bUM9nQ=;
 b=QDFXQBBlJz7FUVeynrfeAOShpAAuidNsejE3zYOMbIvLJXwQHk7FqhhYKHITqVveRO
 A1pMH1F27Jv6+czGiKFPUPB1uiR/ht0AoIcqk4sn20z4dJcJm2E6RvklS9y6qF/+i/iK
 r4SohX+XzTQLKjQwNWNpVFpEC6jaNdHMZqVUTXqaqvcjC1mPbA2WkDbf1aed/rI8XzZ0
 Wy1ZLEXiZukBBfswhMCbL7QHyqckh90+e60DD0WGM/vrOHcNug9BtniGM0HzhGwuQzo8
 Vph0Uq2pGihVoIS1HVmzUB8exsiH/OzbMtjmqWjWV7Gz7KWuTu9HywaZ/HCrKJB54OTi
 Ungw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797358523; x=1797963323; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hh1LXqT6ZrBP5GdGEg3ioSOurEpqdWySPd3fNbENhos=;
 b=MxIbiQOn68wgAYRWUIX3JJmQfIAaGubAe49FLVkxHgx9gLkYCuXHxinSyPACdT3Jjj
 FclcSB0+vgSEZOn1kEevuVjfYY+DTvj5HjlvTbS63paFte7fkA1rBedbjmOFyYhtlnG2
 WEdwOA9Bo1dBLAo/xU4JWIulYhqt7KFfywY/HH5su7/0dhg4YEheBXbq62IHxP0UEm1K
 rUDgCzkCkbH2JtL8qjZw5BPSDDTjw09o1l1vX3PtkHnyPUVHC4fGrFaSKO2MK0iynICh
 mhLgWhtmYeofw3mWbsvwpY8j8bGngWRjE9Zv6f5zH3+0qMcS/byLpuHdfmtkJtHLU9uG
 YK8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797358523; x=1797963323;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=hh1LXqT6ZrBP5GdGEg3ioSOurEpqdWySPd3fNbENhos=;
 b=gvW3mgWJ0ncp+bi3VJGQxDAC8b4IAIijieajBT82FL6CFIA6eWEcxgQhBAeRwVy7PB
 ziXOPa2BK4cPvVqPTTiTj08qIXyj90FkoQS6z5qS57k65zXNagDFxHtGGNX7sukpIgCE
 QVqn2ECAJGZf51ndWfv9WGDq6C4zkbVjvuWu98mlpSM0peSwQK/kWaZ1yAnoeSVcOLMo
 81hp+xt8gGHrako6Yn2AVKubRQPNk2YqubifHry/Lts3yqN93fKeiw1oQKfGLWGZtPwo
 3ObYab8z7seG8XlWhb7GZNSsFVO/mQb7kv0Vs4HD1BQq/2JE8oz5YcdFuyqDAEoY0mGq
 5oHg==
X-Forwarded-Encrypted: i=1;
 AL+hErGBOkFmkmdTKRmGNRs53POMUGiADBMY7cpDx0Pc8KzA7wKqAn7wBb1cubnX+E/9UbfS+HomeGPLRHk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGKONLBaV9i3PM3+7Pbpc1/wDNofSFKWdmpvWMYi7RdOHZPf829
 TsHa68R1vFtCb0ixMFzoIFwuFoWmclv2YzNn0djSfqDJQovgDXXZ248i8Lb050SUC6E0RYnidD0
 YPtlyUzqqxF0YXrCG7bTY8ao/BVGZ/sE=
X-Gm-Gg: AZFdTZfd9FzInY7yTUPvuVC0PTYFoqnuCe/tJ2bhDI+AdJ9Cg+ESX2uabG2RxdFF3tl
 OXDU8UnZOyFJlhpPAlaNxjo4+WMlcQLkLO1Liz2jsacQFIrMUI0KXUzjsJlF2vGRzXX6uRgrtiX
 ybt6LdlQIE/juF6oXrhOe/wNOoAN698Tqacno099nh8tm889Kk5zUkKbfIbHWniJpml2bTUTwRB
 xgX/IfqBmdhOtOlpsuXwS4YiY834+rkW7PiYVN2G/TZuVdPxrbZvt4w4Q7rBhW0h4f0gO26JMxF
 tCWRU8VypfuhCZMo15lwwar6ELnl8UWVg84/MiPKrSDdPVQQbQgd8ftqi/uW4IyCjGp6PmLEpu4
 8jyV50hvLdaDzCD6hPDDYuNHTe56J4zVsKOmL1OObTevEzGvkLKxvWIJMlt7nZelgJtO8DAKk9J
 D3TzK6uI3Soa9Vmi2ewqRowveaL8B/v+VTS1c=
X-Received: by 2002:a17:907:c241:b0:c55:9f2c:c34c with SMTP id
 a640c23a62f3a-c566e5c59damr35039966b.17.1797358522388; Tue, 15 Dec 2026
 10:15:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211065643.14520-1-beat@softbase.tech>
 <20261211070234.15862-1-beat@softbase.tech>
In-Reply-To: <20261211070234.15862-1-beat@softbase.tech>
From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Date: Tue, 15 Dec 2026 19:15:10 +0100
X-Gm-Features: Aa3M54rbpnboGHng1Y7prK0t2Y1ogCmfN-p0bocr3N80xwqliCsS0RHZtVcf_0Q
Message-ID: <CAOE8VumgR-7WaFxHutRsLMnrHkKZKJQYLHw94CNzZkhiKssLQA@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] drm/msm: fix CTL/LM swap on color management
 changes
To: beat@softbase.tech
Cc: dmitry.baryshkov@oss.qualcomm.com, robin.clark@oss.qualcomm.com, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Beat,

On Fri, Dec 11, 2026 at 07:02:34AM +0000, Beat M. Liechti wrote:
> As you offered, could you repeat your tests on this v3, especially the
> first login after boot and Night Light off/on?

I retested v3 (both patches) on SM8550, on top of v7.4-rc5 plus the
board support, with KWin 6.8:

- first login after boot with the external monitor on DP, the case
that hit the swap (login screen on panel + monitor, session on the
monitor only; at the login screen DSI is on LM0/LM1 + CTL0 and DP on
LM2/LM3 + CTL1): 3 out of 3 good, the panel is switched off and DP
stays on LM2/LM3 + CTL1, no SMMU faults, picture on the monitor;
- first login after boot, internal panel only: 3 out of 3 good;
- Night Light on and off, and its preview, the colour power preference
switched both ways, and DPMS off and on 10 times, once on the panel
alone and once on the monitor: no SMMU faults, no DPU errors or
timeouts, and every real atomic commit succeeded.

One thing I should correct from my v2 report: "no rejected atomic
commits" was based on KWin's log, which does not show failed TEST_ONLY
commits. With drm.debug=0x10 I see, on both v2 and v3, that KWin tests
each frame of the Night Light transition with the new GAMMA_LUT/CTM,
gets "[CRTC:106:crtc-0] requires full modeset" (the CRTC had no LUT
before), and falls back to applying the colour itself. Nothing visible
goes wrong, but on the panel the LUT never ends up in the DSPP, so the
case v3 relaxed (clearing a LUT the CRTC already has) is not reached
there; v2 and v3 behave the same. On the DP CRTC, v3 rejected a single
test commit during the same sequence and accepted the rest.

Tested-by: Zhongyuan Zhang <zhongyuan026@gmail.com> # SM8550 (Xiaomi
13 Ultra), DSI cmd + DP

Thanks,
Zhongyuan
