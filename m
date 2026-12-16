Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B546606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G32nj1uk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E216D10E3FA;
	Wed, 16 Dec 2026 23:54:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 85DF610E3FA
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:54:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3DECB40A24;
 Wed, 16 Dec 2026 23:54:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6535E1F00936;
 Wed, 16 Dec 2026 23:54:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797465253;
 bh=OslF1c+GzPB6Wg7fO5iBH1ChOwK0EUFaoXkGlFqDMvs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=G32nj1ukqrA/9NSsWdRkEFArCSKZU/d3N0HJcXquMzFr4PboRnTeCCGnO+ieUWbCN
 0R5PvYG2KFNLeZ3z3tOehNF+/ZA3dwEa/3qRS1FlAvqBWMapzCFLH9XyBaCULF5Wuv
 L2VaQgJ66htSERz7Z3dLsELirlVimuEdj/xxufwyonfpC69TE9yIpbBmv+KjwSE4N1
 MsS4YBaeTTT0gzJgCoMVxbv+Lr4FPV3cT+KRucD2sdrLxzoD/q7zbHxaS1mUz6+Abp
 DDWG2VzOTXyyoz7a4nLhCsQh7XFoKfdWdZsrldrzVIW5BvVW3GtwoQ8Xp4tIUpkkbE
 wrsq6iZM4HJJw==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH drm-rerere] nightly.conf: add drm-misc for-linux-next
Date: Thu, 17 Dec 2026 00:54:02 +0100
Message-ID: <20261216235401.3885681-2-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212010057.3459102-1-dakr@kernel.org>
References: <20261212010057.3459102-1-dakr@kernel.org>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 01:59:32 +0100, Danilo Krummrich wrote:=0D
> [PATCH drm-rerere] nightly.conf: add drm-misc for-linux-next=0D
=0D
Applied, thanks!=0D
=0D
  Branch: rerere-cache=0D
  Tree:   https://gitlab.freedesktop.org/drm/tip.git=0D
=0D
[1/1] nightly.conf: add drm-misc for-linux-next=0D
      commit: 12627a3c6f29=0D
