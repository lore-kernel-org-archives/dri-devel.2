Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BEDD606A333
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 22:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lorof88Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C47010E2BA;
	Sat,  5 Dec 2026 22:00:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE51110E1DF;
 Sat,  5 Dec 2026 21:59:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8667E437FF;
 Sat,  5 Dec 2026 21:59:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F9DA1F0092B;
 Sat,  5 Dec 2026 21:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796507998;
 bh=uCx/kUneJSQeUjQx+Yn64O5s+N3I6MjuOPDEf1z9t4g=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Lorof88ZK7TmcPBBcH2ACu1uDlb02S+O5xg+LiN3EpfnspLhnAZ8+PJxTPHihh/EU
 097ElM2Caxwus+5Smqvi11UAvyUY4l2tY+9eupDSUvu9qUxH6YBgLIp24Xr2PuVEhN
 7fLy4pdpxtWAjaXsNUuXYkEuEl9PobHI/SKdMA+vHadNQVDk/0vyr5ksw0K/x4Mu6c
 pIl8hc3WXSXdVmN+vZAcyOsUKDHjQvBTWlmxYVaC435OmEL6it0sc4SPQG/P0aHbjk
 HUkcf76P2cWKmgLiAtUu9x7mkaWQjNe56xC2srxaNQ3UyXexnndI0e1A6eqLX4qfH+
 2HRUp4Vl2tGsQ==
From: Danilo Krummrich <dakr@kernel.org>
To: Armin Wolf <W_Armin@gmx.de>
Cc: lyude@redhat.com, dakr@kernel.org, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, airlied@gmail.com, simona@ffwll.ch,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI
Date: Sat,  5 Dec 2026 22:59:54 +0100
Message-ID: <20261205215954.23582-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107001330.403365-1-W_Armin@gmx.de>
References: <20261107001330.403365-1-W_Armin@gmx.de>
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat,  7 Nov 2026 01:13:05 +0100, Armin Wolf wrote:
> [PATCH] drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/1] drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI
      commit: f3c74d724c1f

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
