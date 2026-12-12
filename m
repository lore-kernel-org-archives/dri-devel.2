Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3F1606A32E
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZ6cCFLc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9ED510E43A;
	Sat, 12 Dec 2026 20:02:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40A1910E43A
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:02:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1E8AF60E6D;
 Sat, 12 Dec 2026 20:02:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4BC31F01567;
 Sat, 12 Dec 2026 20:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797105744;
 bh=XQESKaDPSBDYrpmzHQYlwHsI8HEXl7IeoaUVH6+5VaE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=GZ6cCFLcUeLdVShqBFeNm6iZTzUUF894eT6svt4lZEb1e3fq8VD0xBsUjLo96Y+pF
 JnHUcZN6UUkSIDnOOi258JRAPuIiNsICQFecdETImpOaYkdNvQMFF1rSZ4CAWl4Hbx
 VndMed+VfNSHzY3FXqjGHq/vK9BOnW5gLYbzM6yTG6c6tjgO/hvqQ5zqjz2MhkSfII
 praHQQNfTJYn+1ExjuYHBkts2K5djrFdhp1Xo5YhbvE013AUhtb5kd/au9yKKb5MOF
 wyA+Rr4So6zWFkLkPHpmzllXLtCLqqgBCvXuIEPYGziYVjnd3OoucU4a5kLQYVae7K
 Ru+LJJEm/sZVA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, Huan Yang <link@vivo.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Christian Koenig <christian.koenig@amd.com>,
 Gerd Hoffmann <kraxel@redhat.com>, dri-devel@lists.freedesktop.org,
 Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
 Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] udmabuf: change folios array from kmalloc to
 kvmalloc
Date: Sat, 12 Dec 2026 15:01:57 -0500
Message-ID: <2026-12-12-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-udmabuf-61-v1-1-b48743a6657b@certik.com>
References: <20261211-udmabuf-61-v1-1-b48743a6657b@certik.com>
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [PATCH 6.1.y] udmabuf: change folios array from kmalloc to kvmalloc
>
> commit 1c0844c6184e658064e14c4335885785ad3bf84b upstream.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
