Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7C0606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=kSjrlKU9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82EE310EDD3;
	Mon, 21 Dec 2026 08:36:10 +0000 (UTC)
Received: from out-zbxj-a75.jellyfish.systems (out-zbxj-a75.jellyfish.systems
 [198.54.127.75])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 358BF10E833
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 12:12:13 +0000 (UTC)
Received: from localhost.localdomain (unknown [178.226.34.52])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mail.spacemail.com (Postfix) with ESMTPSA id 4jsgHZ2mcqz2x98;
 Sun, 20 Dec 2026 12:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
 s=spacemail; t=1797768731;
 bh=9J8YxF7yvCI4Vw4mE/I1SZMSKRPuT6HEYlyMsu9rSKU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=kSjrlKU9lpoFhLiNXa8Qv+k7cwh00rF5BrS+9L1fIUSkLEc2qPw8VWkQybNlShh1I
 UMXsL2eck3mAw+fl/nynP+mhwRXGQsUwa9OQA9ZhTzx/FZdGNkd0RpxtUm+TOgn9D3
 q+CAHa25hxjs9k9v3SRVYmxjDiBFRnHl9C9I6lR5xl6/ZCnVI1MuAYAvy26fsxygja
 CkcgqmWW03FNflI97yGCwifrRQar6vwqLED6L02u8e5MOg/+Iel3IgNPEkedogu+re
 +AKoMJATS0WKs6EzFQ6iqxYqqUwJuK+RK4dVtCeu+bHvA9va3T4G2myjIfWIYfm5Ua
 i0sdO9bakRoyw==
From: Ilyas Mallah <github@ilyasm.dev>
To: deller@gmx.de
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-omap@vger.kernel.org
Subject: Re: [PATCH 1/4] fbdev: omapfb: Copy compatible strings with measured
 lengths
Date: Sun, 20 Dec 2026 13:11:58 +0100
Message-ID: <20261220121158.10516-1-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
In-Reply-To: <5f3154ec-07b0-423c-88ef-55dc25d3139c@gmx.de>
References: <5f3154ec-07b0-423c-88ef-55dc25d3139c@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: github@ilyasm.dev
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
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

On 12/20/26 11:41, Helge Deller wrote:
> has this been runtime tested?

No. It has not been booted or run on OMAP hardware, and I don't have a
board. What I did: built the touched objects with W=1 on linux-next
and on your for-next, including omap2plus_defconfig with FB_OMAP2=y and
DRM_OMAP=n (clang 21.1.8), with empty diagnostics. A full kernel link
and any boot were not done.

I also compiled the old and new omapdss_omapify_node() in a host
program with stubbed OF and allocation calls. Both give the same
installed compatible property for "panel", "panel\0encoder" and
"panel\0", and both leave an already prefixed "omapdss,panel" alone.
The new code installs nothing for an empty property or a NULL value, or
when either allocation or of_update_property() fails, and frees both
allocations. That checks the logic, not behaviour on real hardware. I
can hold this patch until someone with OMAP hardware has tested it, or
drop it if you prefer. Patches 2 to 4 touch other files.

Ilyas
