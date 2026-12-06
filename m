Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABCF606A322
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 13:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=H0iVpng/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8185D10E194;
	Sun,  6 Dec 2026 13:45:32 +0000 (UTC)
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B53F510E194
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 13:45:25 +0000 (UTC)
Received: by mail-dl1-f41.google.com with SMTP id
 a92af1059eb24-1a3c08d6928so3662737c88.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 05:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1796564725; x=1797169525; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+QwkJrhZlcIa62XRxKlCryFxFEHN6KmAq6QCjDE4Ebk=;
 b=H0iVpng/V3av73icsjbo1NIe1/FBN5j+Lyjp+RKwIecIS2vLyn0yhd8JreE5J4UhFc
 CTC1OdjxL2hCkAElIMUUcjW3MgzfsdlRTnt/3VD/d68RjIi/jUnlSN6LamFWVwrJ9x2f
 TsKWslbv82UAioz2slBP4P/mPOlMBaj8hwePs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796564725; x=1797169525;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+QwkJrhZlcIa62XRxKlCryFxFEHN6KmAq6QCjDE4Ebk=;
 b=JlfLijvOfS4uYS2SJFUjw277aFrsufBMWFDUnIWNAADWHiag4UtwtHFB/pccmYTIK/
 DKW/42TY0CM9QGlIgkEciIX0s8ZpDavOiPFxUeAlEhlj49/rxHW5eFAwB8pHTgW5p3zx
 99bvc79CgRcjI62TFvr2DEnvEamQHyVCFaj4pKk7/IWfqCf+0vhxG3btPfvpLlCJSgTH
 qvZcNG9LwGqYiXcJkgPdCBJTE/xAMrBC+OF4BT6Qi7wbLnjn9AeQveQ0Y+tL1RRoANgZ
 TUKXiZXfNC4gGDIX3v+tzll6QVwS6P4j7wrKsLbVdrD0p5+lwJZg8C2bBpmabmdqlRT9
 WxGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEZS2nyNFHih3XBY28pxOjWFD9F0zCcMFXbvOovaE8JObzWD2umH1qk1gypXrxOmJ9QroFPKQgnxEE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEMcXpjKEfSVgXWOflyeCWY0W+JrolA9UgbldlmmVLNW0jPIqfq
 RKdfdPqxVS9F7pisFHG6Kq7uV1PW1GVhBHuOtdzfZ5UCrIxWOePnHlTvinO5JpKc4ec=
X-Gm-Gg: AZFdTZcgZUi8sxwDLP6HyqknsDvDVz5qBCyO2iT8r/YcfoxtHVtvxJWzHEJOvJEYXuq
 EJKud/huGL0mo5Aog0xD6f79Q2lEo6PmLCwvCkFBlI0HW1ZQ0sC3/+JwvYJrsI1G/dmPjRxV9W5
 uc+dpRSQxy2zAsz5VbWqeGxLUzn33OHVd84Jfni9UFxw0V5NhId+U0bu/Dmo9i77qt28++ptsk4
 SaBiGjkvLqpn1Gwmb/Daz5qWbqOumM0UVXZSgN/3j7Rfa7x92b0dvwBf8RhOEP5sqDaXoX1ynT4
 HxEIlKhzGnKpfqc8OMSoom0KTEMlr+7TD+Ejuth1r6qRFZLFB2YOAuL1e83hYWt4LLktKPDDKSb
 sdZGWri8i2LbVDCfQCePr+lRGBREZJFn+iYR14srRnOLGkpnnLqW3Cu4aUqhh19n3CuYsi6xhQf
 d10a9CYByLiHmVdiVmjStslnaz94X92VEkg8t40eXAi5owjja3ZEfIBwRbrlpoX7fKyd5Ry9eIs
 cSkgP0WJ9Tuh+CJjM7xyOqoHkcuqcUPqxqgvFZDh5UVFUjUG3jvW6XpjMJIdAs2RatoCRwgYJpK
 Wv3OuS6lrdxGkDU7qhx4io8AiogW2oaFIwMXO83RQBMMYUjYNMyCnUye7xprTBAKWPFBoNJ3iTe
 L0xmUTp/W7uqA
X-Received: by 2002:a05:693c:6304:b0:386:c3ad:dc25 with SMTP id
 5a478bee46e88-387522038e8mr8427127eec.34.1796564724650; 
 Sun, 06 Dec 2026 05:45:24 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38751f0f658sm35588623eec.0.2026.12.06.05.45.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 05:45:24 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Gyeyoung Baek <gye976@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Arun Iyengar <aiyengar1990@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] accel/rocket: Use the component framework to
 aggregate the cores
Date: Sun,  6 Dec 2026 22:44:57 +0900
Message-ID: <20261206134457.15009-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-component-v1-1-57d3585c69fd@gmail.com>
References: <20261206-rocket-component-v1-1-57d3585c69fd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gyeyoung,

Thanks for this. I agree that registering the DRM device at the first
core's probe is the root cause.

I ran it on a ROCK 5B+ (RK3588), backported to 7.2. With open() polled
during module load, no open() saw a core that was still probing, neither
in 20 plain reloads nor with a delay before drm_sched_init(), and
inference on the three cores is fine.

One behaviour change: when the probe of one core fails there is no DRM
device at all. With 97e48904cbdb ("accel/rocket: number the cores by
devicetree position, not bind order") from drm-misc-fixes the remaining
cores work in that case. On top of that commit core->index will also need
rocket_core_hw_index(), as the bind order skips disabled nodes.

Arun's "Serialise core probe and removal" [1] closes the same window with
a mutex over probe, removal and open, and keeps the cores independent.
That patch alone also passed the same test here.

Tomeu, which direction do you prefer? My patch is only the minimal change
for [2], I can drop it if one of these goes in.

[1] https://lore.kernel.org/r/20261206-rocket-fixes-v4-4-75a6279bce98@gmail.com
[2] https://lore.kernel.org/r/20261203140128.6813-7-tvrtko.ursulin@igalia.com

Thanks,
Sidong
