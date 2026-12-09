Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1306C606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=eoIGYNye
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B25F10E236;
	Wed,  9 Dec 2026 09:33:35 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D41F810E236;
 Wed,  9 Dec 2026 09:33:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=75RLfWsThMYh/UZCzKj+xXLe5ePO+sGST8aThHXxrmo=; t=1796808808; x=2112168808; 
 b=eoIGYNye52TebrS6yl9/ZwFE+QEPF/C5Bhh2PcVvgig+OnRBhSfBJPgH7ejgOXq08VJuyqqrySG
 s0awl6JZUwrf+rUPTz+zJAgxVjpS2o/FaE43zYQsEE2+1e+8KQtfMntzU4zto1sHd0dxSIFBLxVNM
 PXOFuj+4nBkfrMXJdF6gfEkfswNKR/bved1MZ2pIjnkcy0HzdmxbBA0teXtOGbBGDumzO7qdJq+YG
 1R8llCMRvAiJpECFA6csaN+Q7iSMw1uYW7Ibp+IcUGPA3g/yFKBcOelXoVd+xfXmvj5NtVjsYrIBm
 acHVwrVjSfRdRGFNa3PUwY2pt2S6MisYDZvA==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xbE3B-00000003qQj-1cc7; Wed, 09 Dec 2026 10:33:25 +0100
Message-ID: <72b87606-92bb-4979-b56f-fce1c7684846@igalia.com>
Date: Wed, 9 Dec 2026 09:33:24 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/etnaviv: Release context id on failure
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 etnaviv@lists.freedesktop.org, stable@vger.kernel.org
References: <20261203143607.7351-1-tvrtko.ursulin@igalia.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261203143607.7351-1-tvrtko.ursulin@igalia.com>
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Gentle reminder if anyone is anyone on the entaviv side would be able to 
give these fixes a smoke test and r-b.

Thanks,

Tvrtko

On 03/12/2026 14:36, Tvrtko Ursulin wrote:
> Cleanup on the etnaviv_open() failure path is incomplete in that the
> context id is left allocated. Fix it by adding proper onion unwind.
> 
> Failure mode is that when more than ETNAVIV_PTA_ENTRIES files are opened,
> subsequent open attempts leak kernel memory via dangling XArray entries.
> 
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Fixes: d306788b6e1b ("drm/etnaviv: allocate unique ID per drm_file")
> Cc: Lucas Stach <l.stach@pengutronix.de>
> Cc: Russell King <linux+etnaviv@armlinux.org.uk>
> Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
> Cc: etnaviv@lists.freedesktop.org
> Cc: <stable@vger.kernel.org> # v6.3+
> ---
> Compile tested only.
> ---
>   drivers/gpu/drm/etnaviv/etnaviv_drv.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.c b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> index ec1352c1b09f..7bd7aef723c3 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> @@ -79,7 +79,7 @@ static int etnaviv_open(struct drm_device *dev, struct drm_file *file)
>   					      priv->cmdbuf_suballoc);
>   	if (!ctx->mmu) {
>   		ret = -ENOMEM;
> -		goto out_free;
> +		goto out_id;
>   	}
>   
>   	for (i = 0; i < ETNA_MAX_PIPES; i++) {
> @@ -98,6 +98,8 @@ static int etnaviv_open(struct drm_device *dev, struct drm_file *file)
>   
>   	return 0;
>   
> +out_id:
> +	xa_erase(&priv->active_contexts, ctx->id);
>   out_free:
>   	kfree(ctx);
>   	return ret;

