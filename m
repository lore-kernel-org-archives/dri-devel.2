Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EC9606A33A
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xu7/ToIB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8800410FBF1;
	Tue,  8 Dec 2026 15:43:56 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF23810F8B9
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 10:50:04 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so419457f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 02:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796727003; x=1797331803; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:subject:references:cc:to:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1+NQ/rGWMiTdExNIhHH6U4Y694MuUW+3gV6UoIQlYEs=;
 b=Xu7/ToIByv3adGbiqwVybUwkgV7c+ztS6souOWUlZMWTPHrdxxD1m2Qn+soYLK3Hk4
 nEA7idkxmPHkYw712JoTQeMjWTnol8wHW2jIC8Yn2wb1NCSzF5ztnY5mdpeuRjYfZ0wJ
 XvrFvr7vvy8phmULKY2Ig1RC58jTslV2C/8Qw6gK4rUk9AuOIQZrlhlOKcyE/njLcTH6
 6bvb/ZuYwx3q7+OcFLNGfOqmEuKJI/qTW1dzGWUhlrD7uqypm11HuS74MHlg9J3Ov6p9
 BEVSVB4TGa5VdhJX/U6Km2NsmFx0Efr0gETcskrNMQgnX4G9luXQsFD2hb5JOE5L6eTw
 5fww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727003; x=1797331803;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:subject:references:cc:to:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1+NQ/rGWMiTdExNIhHH6U4Y694MuUW+3gV6UoIQlYEs=;
 b=PZJsLmBGfcV07AXZ+7kN+gfTsXpJOQsTFg58hHsjHyeCvlHnLROaV5cruEfFYI8KGO
 351Np1+YrxGzqdKJ9snjBEr9hnj/5SzkVaLCCMqzgTDgIz2wPGx8pFLvIfejUL9bJF7N
 1G0Mnqut6Qqu2o4hdsTxq15iz+BMQUIyViAChDkp12jlS+SQjgLGbBBPyS1DUMYPNcZ3
 /UEA32VgsqxRsOhaBKgyBOBcfGu0aU6sE6IUfCp4OrtkdqNASKJbhhKdmeolCQFlW/OR
 criwimkLhmbRfX6Ek0cI18fTrE6WE0qxOahgYF6a3bsezYKLvvQvLRR8UJLymfnjg+8E
 GK/A==
X-Forwarded-Encrypted: i=1;
 AL+hErFaF9M0ZrBUrdVseTIJM7VL2CUvJvlF+KoI5nvbMGByMXNTU0AfpvZrXmmnApQIfQHuzlKkjIrUuvo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/IzpSRnz8iB1fP/ZG37Y+BpbCHei7WTdcbw+bIiObgwOxOHiug
 +w/vYp1w8gN3hcySo9Butuc3dWz9sLRdmphoXJlQGE8mWrgHjZo9lMXY
X-Gm-Gg: AZFdTZe6EkX5aSiAgIDWS5thqrOXqqRx9byTTL4OirHi2foctGmPHo9hfa5LHi/9hfj
 ZcWGsM0llcIRquJLTRtq4CHhaUfGC/QyPJxVb4TcPDoFwjxJ4SHV+Ly3HkqLpMSy4sjRfl8y0eF
 tsiWC1EiozWsxNMFcBuvdpwswmLRX5xjVQ87yPuzxEm6mTlRxqpKmNfoYv7/MkTqpSa4f7vdyLI
 CwVhiMwzoYZtggPsgXFQgpboAZ3ZT4eHwLwMZFMDZbbOiJOMgDMgjPI3iYClcfs/zTVL5f/kxRf
 7WQ7d5e1eLosNB720xJ3C2j7bWRT58lOlhgKyju2pSddxzB/JhQeA4WoFSttdj5mVSbOZmW7xfz
 DpY20u81Gqd0vE7+Xv/SoXe+Nk4UHEYNjlquxPaUPgaTZAPYjW90aXSdc4f5eEKojzi0KzhspuK
 nJhsEgdBxiUSZu4nPMjO7VKDRLjtq8/5uXDGYk+FhyFqIv0gs4tRmbbLLe9xaqQxGs69kxZZt2y
 3R5ObUbVpIKgWuIGuR7OGaIEWx9kqH+bgfqMc8HjPMsR04MRnYTz4RS5we2TElzQZZoHXZEn49F
 qDGscos1vsOy9gC6wmUmP3OSssInaxvwRMK//oWfC6YCUP6bPA==
X-Received: by 2002:a05:600c:a4b:b0:4a7:8fe8:130c with SMTP id
 5b1f17b1804b1-4bbeb8d0de5mr250691995e9.28.1796727003078; 
 Tue, 08 Dec 2026 02:50:03 -0800 (PST)
Received: from [10.21.229.134] ([57.133.151.69])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad349sm29195239f8f.16.2026.12.08.02.50.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 02:50:02 -0800 (PST)
Message-ID: <591ab5a5-53e1-4ece-a470-a7b578214cb0@gmail.com>
Date: Tue, 8 Dec 2026 11:50:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: xiaolu.xie@intel.com
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, jani.nikula@linux.intel.com,
 ville.syrjala@linux.intel.com, imre.deak@intel.com,
 Marco Nenciarini <mnencia@kcore.it>
References: <20261020021714.62573-1-xiaolu.xie@intel.com>
 <20261020110418.1272170-1-xiaolu.xie@intel.com>
 <20261020110418.1272170-1-xiaolu.xie@intel.com>
Subject: Re: [PATCH v3] drm/i915/dp: clear and restore MSTM_CTRL around MST
 DPMS off/on
From: Janick Martinez Esturo <janick.martinez.esturo@gmail.com>
Content-Language: en-US
In-Reply-To: <20261020110418.1272170-1-xiaolu.xie@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested v3 on a Dell Pro Precision 7 16 (Panther Lake, xe) with a Dell
Pro Thunderbolt 4 Smart Dock SD25TB4 (Synaptics VMM9430 MST hub, branch
OUI 90:cc:24, dock firmware 01.01.17.01, MST 09.04.03), three monitors
behind the hub (Dell P2722H 1920x1080@60, Lenovo LT2452pwC 1920x1200@60,
iiyama PL2770QS 2560x1440@165). Kernel 7.3.6 (xanmod) with v3 applied.
The only change needed for 7.3.6 was the context of the
intel_dp_mst_verify_dpcd_state() hunk, which still uses
drm_dp_dpcd_readb().

Without the patch all three monitors stay black after a 15 s DPMS off,
on both the old (01.01.04.01) and the current dock firmware; only
replugging the dock's Thunderbolt cable recovers them. With v3, 15 s and
60 s DPMS off both recover all three monitors. The log shows
0x111 <- 04 after the last stream is disabled, and 0x111 <- 07,
POWER_UP_PHY and a LINK_ADDRESS re-probe on wake, with no link retrains.

Details and logs: 
https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9915

Tested-by: Janick Martinez Esturo <janick.martinez.esturo@gmail.com>
