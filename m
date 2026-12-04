Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F75606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=c1Q134yE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6979B11307F;
	Fri,  4 Dec 2026 16:53:26 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1BDE11307F
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 16:53:19 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-385c497bf94so2572784eec.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 08:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1796403199; x=1797007999; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AuRQJbM9uEtCmqqmtlrQi3VlXqtlB6CeADDM05aNV9A=;
 b=c1Q134yEgyEgCTNEFqiqQppax4EXyq2x5+S5msKYUh78itdacONDemh9KhMxCnE/K/
 8EkKwLxiKmGQEKNOON6BcGUFGH5HVsReCD+MqNupC4SFSwx88b4xY5fv00Pl26G+fTko
 KjEZAElP7cAVMhjP+IYVzDz/CXi6wCwVKSrJg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796403199; x=1797007999;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AuRQJbM9uEtCmqqmtlrQi3VlXqtlB6CeADDM05aNV9A=;
 b=EBIvLO78cXEZ/iNaZ6DwUTMOsjMB0WQPP8MVU1q/+cJmEa5RFyA4FTG3hpcyhs4ERV
 t66cg0z82HNKJfjI9qT6jv1ntN4VcsdC0QnbSWFZLA1BHES6kXTXxU9LqcSy6WtSXs0R
 ORtD4XKZ6EAjcIcwmNiW0HYuKAsMcd3fA57dwPtr/jCJl7/Xz8JCtvN/MBueLkfi1n27
 Hmp/5RX4mXXobD5saXwSBuN18mrPASBivLl4/oANacQ/3k0QoQJbivdzk2DYPftkGu9L
 s5EbR9tYwp0fWcHRVT5tOI3hdisEPP+T1745HzLqQOqgzFUBZXckP0c55xsgsD6+kdqn
 ZCPw==
X-Forwarded-Encrypted: i=1;
 AL+hErFkj3VGmo5ymA5nWNRvsGdFvYwZUu8KVfDfLnFDmK3CZH6b+FxTy03UkXwbsnc96WmMnI5M50GzrrQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFqJfZqorOUEtNw+JownPU2mR1y5O1O1JapQsXLKxNqB8++eICd
 7TMEVbC4nYVs+oBZgfiymD2WoEg/N7fo8zy0o6ARFYYyXxFqG1qnuXCzHEr4+n2wYoESSu428W0
 bEex5QyM=
X-Gm-Gg: AZFdTZem3MPdvzGW4zw+Nw95FVqqBw+ysIjJn6P+grL5upiJwuQzChwLzjXAm5YbYiv
 RIcy3WmyCCs+GbScccWbc7+yxiC9nD23g8T8CXTibECQL8ZrHJtYEEfol3NkZoQAbD0mKxAoiE6
 MidyXk5sd9s6Gh7UMJJQY47dBigLixgJAx1uw87bqtLsKhSgEtdVmrwNb5Lo+EHRIjzoP6rInZJ
 4d4boKhKJuXeQSeNmxMER71/DK+4sRrqE7JbDBSVzHbMsdDZUq+r0byAFjDSaQwJRu09EQ+Kher
 4C9Cs/TEJLoSgS+BCSxBx6S3nSqqkK3nmkYvfABM+JvBj4ge0S0briL1lGg92tJQlsMe+DWsin1
 aV4ejO12j8NJNp+qyacCh4IEQDN5K9JVO8h7JYLZSAddwREjtfmIp7i1XedkMQGGFD/jDb/SyuP
 JoOUKN8YDVkOmCJmQRlvtSRRC92gbv8JycSOjtaGb4I3DhC7IbbM7kczZJUv/zoeWKozSph8BLh
 sryRawNvUHhpoj7Y0hVH9JDKQT3OvLpiioaftpYTgld2kEOeg4t+gA3JyFJTDHnU178lKw0ti1l
 ofwIiWOMwbvJeOhchIkJ5bYlUXgDSCDcfKaZlDtObpovscaqG22p0TgUvXm8WoLQHTn2stQ8Kx5
 m6XJgQyYwV/IT
X-Received: by 2002:a05:7301:2b5:b0:387:46bf:8df4 with SMTP id
 5a478bee46e88-387521d41b5mr2153514eec.28.1796403198887; 
 Fri, 04 Dec 2026 08:53:18 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875207a50fsm9116848eec.1.2026.12.04.08.53.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 08:53:18 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Haoming Gao <Naixumogu@whut.edu.cn>, Hu Xinyao <huxinyao@kylinsec.com.cn>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] accel/rocket: Reject zero-sized BO creation
Date: Sat,  5 Dec 2026 01:53:03 +0900
Message-ID: <20261204165303.262993-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128063844.1537615-2-sidong.yang@furiosa.ai>
References: <20261128063844.1537615-1-sidong.yang@furiosa.ai>
 <20261128063844.1537615-2-sidong.yang@furiosa.ai>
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

On Sat, Nov 28, 2026 at 03:38:41PM +0900, Sidong Yang wrote:
> When args->size is 0, drm_gem_shmem_create() succeeds with obj->size == 0.
> drm_gem_shmem_get_pages_sgt() then calls drm_gem_get_pages(), which
> returns ZERO_SIZE_PTR from kvmalloc_objs(..., 0), and passes it with
> n_pages = 0 to sg_alloc_append_table_from_pages(). That function
> unconditionally sets chunks = 1 and dereferences pages[0], crashing the
> kernel with a page fault on ZERO_SIZE_PTR.

Sorry, this is wrong. drm_gem_shmem_create() fails with -ENOSPC for a
zero size in drm_gem_create_mmap_offset(), so
drm_gem_shmem_get_pages_sgt() is not reached and nothing crashes. An
unpatched kernel returns ENOSPC here.

Hu Xinyao's patch makes the same change with the right description:

https://lore.kernel.org/r/2287DB0FF71AB8B8+1796018957.205946-1-huxinyao@kylinsec.com.cn

Please drop this one. I'll send v2 of the series without it.

Thanks,
Sidong
