Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B50606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 01:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgNIeLEh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DB9610EB11;
	Tue,  8 Dec 2026 01:20:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FB9910EB11;
 Tue,  8 Dec 2026 01:20:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A880A406DD;
 Tue,  8 Dec 2026 01:20:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13EB11F00936;
 Tue,  8 Dec 2026 01:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796692820;
 bh=yqjfGz7nRZo3505wvqdj1q+/YClXCksyHVlXn2mmBJQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=YgNIeLEhxGUZx6mq+4J2ylOu15DngPlnMirvuVGU1LHtOPCo0kY5YKNh2KkAKH9Ri
 MIJTU8Fw43i1cVqZwxrJuTeDFHNsmMFBZ9oxKw9rqZk+8RG2PWsujxGuwZhH+ASRP8
 Ba75VdV7PC8k7Yj2HUSOl+3xicQysvQ9FgURii6k9Z1FtguG78SBtXaTjVyqLWfbz6
 oWynD6rscRFvB4voXvKHdiOfwU3UOA5+8KIXqAPcAUdGi15Z+NymxVJvtfhec97+dq
 V8nNRo/R6AcDf+1KYx9x4RnQDdw00wzNdVtpIrA8rbAKtPyzKmAgi3yaRavM2vhPq6
 fBidfbOuISvZA==
From: Danilo Krummrich <dakr@kernel.org>
To: Dave Airlie <airlied@redhat.com>
Cc: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, nova-gpu@lists.linux.dev
Subject: Re: (subset) [PATCH v5 0/3] nova/nouveau: add configs/module options
 to control binding behaviour
Date: Tue,  8 Dec 2026 02:20:15 +0100
Message-ID: <20261208012015.581790-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
References: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

On Mon, 07 Dec 2026 10:56:16 +1000, Dave Airlie wrote:
> [PATCH v5 0/3] nova/nouveau: add configs/module options to control binding behaviour

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[2/3] drm/nouveau: leave GSP-capable GPUs to nova-core when requested
      commit: 8a855474bcd3

      [ Clarify that overriding the default driver at boot requires setting
        both nouveau.bind_gsp and nova-core.bind_gsp. - Danilo ]

[3/3] nova-core: only bind to GPUs when explicitly requested
      commit: a4c8dd96fdb1

      [ Clarify that nova-core.bind_gsp does not override Nouveau's binding
        policy and document both parameters needed to switch drivers.
        - Danilo ]

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are queued up for the upcoming merge window for the next major
kernel release.
