Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF9C606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 00:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFF3JTOl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 003E310E473;
	Mon,  7 Dec 2026 00:40:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47AF210E473
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 00:40:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 11086440FD;
 Mon,  7 Dec 2026 00:40:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60B241F00936;
 Mon,  7 Dec 2026 00:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796604041;
 bh=TsVjNVuDQY6vbdBfoIu+4lmUfNImWqs1Sju6Z6En/zY=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=IFF3JTOlcmMDYc+dk8T4prA8qSbly2TfGT8nGwlf8FwfYO7muqRRkn54x/XaYbuTh
 3TWHoH570bR5uIWNCzX1WkbPX8rzkY8qsdixBgjd6w6FPEqZ4bLJGl7SY7CWATbgUX
 UBzJ8DutmEzIgh0Cex23tEPYORm3xvqWdgTlS1t+YpvenEWMz6LXSH86kMN/s/CKwD
 K8GAJLZCnxdZtXjZMq4axWYlxjjoXGbYjXjbHh39hrQrs4QrNUfLwnFg87A7gQqI8d
 Ojl5YcklnBR39agVKaV0mqHASy3mx9TJQLk31URgkaq3TZKOgwjgaSWsi2LbRm8Cjn
 29dLh3r34dqtA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] gpu: host1x: skip trace payloads after mapping failure
From: Thierry Reding <thierry.reding@kernel.org>
To: Slavin Liu <bolin.liu@seu.edu.cn>
Cc: thierry.reding@kernel.org, mperttunen@nvidia.com, airlied@gmail.com, 
 simona@ffwll.ch, dri-devel@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260913125128.109827-1-bolin.liu@seu.edu.cn>
References: <20260913125128.109827-1-bolin.liu@seu.edu.cn>
Date: Mon, 07 Dec 2026 01:40:37 +0100
Message-Id: <179660403798.311732.12403904361130460762.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1111; i=treding@nvidia.com;
 h=from:subject:message-id; bh=xuMO+G3s6gdO8VAYTA4z0w2nTpklFYBdonX6+wOa99U=;
 b=owEBbQKS/ZANAwAKAd0jrNd/PrOhAcsmYgBrFgCHHLsz6G2xdApgO8g/vbAjeVDRV2M6dEByf
 2t0Ib8N5PmJAjMEAAEKAB0WIQSI6sMIAUnM98CNyJ/dI6zXfz6zoQUCaxYAhwAKCRDdI6zXfz6z
 oQPDD/sHfTiNolj4IWvvHuvIfG4cTCjXc1zI2uFzsDrIse1NbygCmtAQWX5x7TX4LG55DZcl4mj
 wNkjY/nmGxetUyTkQ6xmXU4Z4d7wQ3+gw94j64qkulmzDNl/OZf5o7O5DmgxPQ8wjzIjM0lRQxn
 s/RUvkDSxk0Zw886f73Ibz4LrRO4+VpxZyRi2+XulIpFXuo9kc7ZqOrfQ/2uzI9UHMamKeosr81
 vkukHSuJIUp+ENw9FGx1nY3wAiXKEHDvmQFj9lcZwpk0jSpEth5scU8uOWMvxIQWYjQCcdvDXB0
 sdiYHe2XnIQBD4CjFZY6fg/M8gnCvEPTyd7MsXTGLin6hmyX1hn/aoqfYjp8luC1ENBNBubLH8k
 zpdKYEEP+xyrTbLxwGRfcWLaSk9YC0bucT21oZXVNlWMaRuOfS2UltUVh5s+wMHHcslVrK+yUqt
 n2rEgJ3fQUcspzBAYPzvVP29zEGT2tvfC42+qvrepmfbd5RpC3vDi3+VvQKE8KpwLZByxKM2Dlx
 AMjFgX+d5RrO/lcysdr/6W77orOxcnYIfS417Z+qvZkn5krve46pNFJnCsApEskb8+hMK0Rph9c
 OQ5pdoYtXAIibnqz7/eFzWqKpHHWiFLlklwCQSpg271+SsRlLGiA+tdYbNbimnusU86bqJmTNm9
 4BHtaNIHhXuZEzw==
X-Developer-Key: i=treding@nvidia.com; a=openpgp;
 fpr=88EAC3080149CCF7C08DC89FDD23ACD77F3EB3A1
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Command tracing maps the original buffer independently of job pinning.
> An ERR_PTR mapping is non-NULL but is not readable. Skip payload capture
> and unmapping when this diagnostic mapping fails.
> 
> Detected by static analysis and reviewed with AI-assisted source auditing.
> 
> Fixes: 3f257bc63c0d ("drm/tegra: gem: Do not return NULL in tegra_bo_mmap()")
> Assisted-by: LLM
> Signed-off-by: Slavin Liu <bolin.liu@seu.edu.cn>
>
> diff --git a/drivers/gpu/host1x/hw/channel_hw.c b/drivers/gpu/host1x/hw/channel_hw.c
> index a8251ec0810c..19949c99c427 100644
> --- a/drivers/gpu/host1x/hw/channel_hw.c
> +++ b/drivers/gpu/host1x/hw/channel_hw.c
> @@ -28,7 +28,7 @@ static void trace_write_gather(struct host1x_cdma *cdma, struct host1x_bo *bo,
>  	if (host1x_debug_trace_cmdbuf)
>  		mem = host1x_bo_mmap(bo);
>  
> -	if (mem) {
> +	if (!IS_ERR_OR_NULL(mem)) {

Like with your other patch, host1x_bo_mmap() never returns NULL as far
as I can tell, and the commit in the Fixes: tag explicitly removed that
possibility, so this should probably just be !IS_ERR(mem).

Thierry

-- 

