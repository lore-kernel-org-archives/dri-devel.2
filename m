Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D69606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kNuigWYb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E70010EE5A;
	Fri, 11 Dec 2026 17:25:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5927410EE0C;
 Fri, 11 Dec 2026 17:25:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CBF0762979;
 Fri, 11 Dec 2026 17:25:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E815D1F01577;
 Fri, 11 Dec 2026 17:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797009921;
 bh=mWLWBmUT4QoI+zl+FcdZZbJ/Ux1YA3ajIjrFI8c7Ydk=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=kNuigWYbIGOPMLi08+JhHbG3jy0DsEkDFjYngxcMDEocqvFT8cHEhWjiUWpBueiKg
 VHDOoblHGrQL5qXWH1RtX9kxaNBoStH9ahBeUmuzs+xGunHZzSrCjudeplPHigc7+p
 7Bwl3ucK1pWe2nkFXzR703z/4W/q0T27Gn6EvkkCdGSzU/7B5ny41asqK4HhzJL948
 pFbO3wZPvNCIlDWf3QlcDWCTiQv+tKY3IKl11/XeqAqopB5jHSNJSzhFVMNmasBAQ+
 89q6NtFO14TxUb0LNWmspOVWsQ1pzek5CzcaoyvFWyW9mejn9ILl+6KbxJu2R3j8/Y
 40QpuJ6PKJv4Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-arm-msm@vger.kernel.org, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org
In-Reply-To: <20261210234218.19900-7-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-7-robin.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:24:34 -0300
Message-Id: <179700987447.429129.7890384441266628557.b4-review@b4>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 15:42:13 -0800, Rob Clark <robin.clark@oss.qualcomm.com> wrote:
> Use cleanup helpers to simplify error paths.

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

