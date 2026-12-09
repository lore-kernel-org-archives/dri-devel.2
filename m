Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20926606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=DfyAw3wg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82DB710E6F9;
	Wed,  9 Dec 2026 12:16:55 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE89A11224A
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 12:16:47 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-3282db206d3so1894108eec.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 04:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1796818607; x=1797423407; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O552swJIZXecuXgbNbdD/Ok8nL2g8rwBYUyWbbZMf3o=;
 b=DfyAw3wg3s5MKx8gBQm5buZM1DNhkI8PFrBe76u+YFrISyRMBNF4g7mKBEuVDdBA5e
 scoDDeTRagYvOqxKxaWl2CkpKEO9KQC0z0HUup04IlOGBYwMgkeniJ++9cjRYpWdpLUH
 iyspvHB1qDsoVsAqd97RSw/E4I5+HYqnRChp0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796818607; x=1797423407;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=O552swJIZXecuXgbNbdD/Ok8nL2g8rwBYUyWbbZMf3o=;
 b=grCHPcXNPRHotvcv0cOkJpSqg031igTeH6SHKBtNo73/7DQH652VfyRZgDQv9uZH27
 vC0RbrfFGAvgkwWus8v8hdR6zndDDimpoIeAVPm1mb5guUcopFgMLEhTKaRvO4u2g+bF
 XtcMfUY00h7Ay6WssOY19zcuJ/JhyQVrcpVU+ni94KoU468e2bAWXEsoh3F9KD0/uUHT
 oKCHZ1IIp/92cJD2wLCj6TNdk46Wv6Kefl24/8FGMd+a3m/mlnrYNU6RoUD96keOVmDy
 B8XCR3UQsdj0BMXKPWLfInorwSIF+PkcBgA59733uedzqEW3jjXQSnFGfeAJu4/OWF18
 Z1zQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFL6rCT3VY2nhlWtTZ7yW39T16F7HuwYFg9rT535PiZ5i+hn2yxqPm3O+RjkoJ5SNM+kFiQyeqe5fg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHS79xkzys9UdxQEfQuG4ppMlOTmfhIBXvCegV0Ahv3gvQvddq5
 fpkgSH4MOuBkTpMYBff346mK8sImbMwBmdgq0iCnShiA/C0Jimp3KKiVKt0T4Cd/aO8=
X-Gm-Gg: AZFdTZfW+gPzrgyN6+LuXO1IKSrHzt5Rf2BdEC3Q1XyQV2MrX9NCqra87kl3keO6h18
 bBznDf475sAUGpDmTkQ7USLrX7elbxvTOqdBQayLd5LjlEpmd9ZtMkyQ5KzsF5RQ7YCedjM+QHU
 QooatshCEyElAueGfK7Kd9xHJLJekpPweY+qY4MoGlakLBXbwzXA1vb4xWN5MBLYVQb1HPxA7SS
 vJI9HB/NaWo2XEbMmFvTuVNEBvG//KsVFqtVQwcW14IpqgRBKizz5s5O6/fBpdXDH6nv3lRdLMY
 D8VDfmxYlYAtpPnKBk40Yatoy1gyCqgT++4rTfIAYhFOYeOBuWL7yLVvbj4Tw1TfzMcykeO/Ktf
 Ti/mOvGxkJ0jZPZt59GIGH+5uxhWuF9Pc9o5doH5qOj+gFkEhzQKQHyH95zzeNel+x1wRzkd6u2
 tQ4hHtyA+AXLTnOULccO8FZzsLFP5xjGrVp666Hrc7SEKpC0EkjOLQyKkCDI6Sjy9qsG+HGSbOg
 VshbAMMnbJhb/txqIqUIJ6Cnd2SMTmstC9vRlqOu8ODiAVN7ljkFdE5A2hK/yt9fTFX03iC2SkF
 wV9umVzh2+qREHL+PSgYH+v4dEQb8FceNqU3lgDmUYw6/aTaatc9++sSfhEAsqXdWAKS+aqnZkE
 jXuAhFMOaYEKH
X-Received: by 2002:a05:693c:894b:20b0:387:4c2a:ecf4 with SMTP id
 5a478bee46e88-389bc3bcec9mr2422833eec.41.1796818607025; 
 Wed, 09 Dec 2026 04:16:47 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm7527897eec.4.2026.12.09.04.16.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 04:16:46 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Igor Paunovic <royalnet026@gmail.com>, Midgy BALON <midgy971@gmail.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v4 2/7] accel/rocket: Reset the core before detaching its
 IOMMU
Date: Wed,  9 Dec 2026 21:16:17 +0900
Message-ID: <20261209121618.432800-2-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
 <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 07:17:13AM +0000, Arun Iyengar wrote:
>  	rocket_core_reset(core);
>  
> +	iommu_detach_group(NULL, core->iommu_group);
> +

The detach is now outside job_lock, which is fine: the scheduler is
stopped, the interrupt is masked and synchronised, and in_flight_job is
already NULL, so nothing else can attach or detach here.

On a ROCK 5B+ (RK3588), backported to 7.2, with jobs that time out
because their client was killed: 34 "Enable stall request timed out" and
9 of the iommu.c:157 warnings in 12 job timeouts before, none of either
in 23 job timeouts with this patch.

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Thanks,
Sidong
