Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11711606A68C
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 21:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqvJc/iR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66BEF10E1E4;
	Thu, 24 Dec 2026 21:24:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A2E310E1E4
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 21:24:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AD8D740834;
 Thu, 24 Dec 2026 21:24:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798147455;
 b=J9J9BqLrk8WiBHcsYWkB0/RdQaQghqVU71UO19m3avmh2w8LdSaaJiCs5j4QVOYjkOK4
 ll/OkWoQz1WONzHMxwNRVckwhjuKXtWEF3K+HHdnr5vtoywlF7Tx2K89+NrEeRhYhhiUn
 8F+bjCK3JIDHyDDYxIeFQE/q6zqlh149i669gB9sNfL0paacRcYRWEYejcXoj5elrHuKw
 mSOuTqxXBwsyzks1l8vkXhjDuZ04+UwhjdIxg3Tf874nzMNV97iQFFDe8/Djh3AULjRjv
 SN0fQeMi/6i+lqAjo/tlbg3us3Mi64uKC8Mrq5mdZ4utRgu/hxN7UO5NYKbWbGdW6Uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798147455;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=Vi44l9GY6TSHPjmzVaC9L2LHs72/Yg0kQUsprJHnOlQ=;
 b=vrkoKrZdrBoJBNZt42cbiEwqSrKZWP6VpYF+lBVV5wdBoHOjk/N+qfPQMg0I4I0g8Hp6
 Ffbf7g/TqCJTX8TK2gemqBCEqA7fjg4GqucGHsPK95d0WyT1VNpYUu22H6u4JxbIUSZuj
 mbBpughYH5bg2bwFAfPoYx7zol9XUlAlPyTVRwqSO4d56cZFz+qQSa7kNQBI6eaM8MOpk
 fMICMicJvCnp0NcHev13HcUnRtG84O0qoMLVNp5lwCNMKOzzDqC7R0l4UNsiI3K8dr50d
 ny1fb6cAVoByGrKuTkteyVTnUHrtvW9q1+OQCsvFEDDM8sVSJ4n85Xc8Yd5YlVXL+eg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 18FB11F000DA;
 Thu, 24 Dec 2026 21:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798147455;
 bh=Vi44l9GY6TSHPjmzVaC9L2LHs72/Yg0kQUsprJHnOlQ=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=eqvJc/iRrgYkmUhMOD9ZyG+zhZpI89HVttq+hTVMq65sTwicsV2JYUAOk3Rtjitd6
 sTE7i6nKHwTPHXVUfwwlz3TuGLAdYbDIYdenbwluMX2bm5C6n6F2nXsZBS2x3LjhRV
 cLHXvYYqEnbKyT4k5+te+4n2d6dQyM/DNQWsXSydKb4B4MPFnscp0LLt9qbSqMPj2+
 bNE7w5ZzyTGwQArox3dfSmJS7ahEpkr4RUBYLK5NPqx6xbPHv36tnI5INFKnJEB6oU
 /unrB7G57nXV50nr2hjtA1h7OcuG9MxxDx4XgKSo9lQZuxYvxc10xRYl8ITHMr+L/l
 j41eHrLahgeWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 89278576A7;
 Thu, 24 Dec 2026 21:24:14 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Subject: [PATCH 0/2] arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable display
Date: Thu, 24 Dec 2026 22:24:10 +0100
Message-Id: <20261224-gts9wifi-enable-display-v1-0-59c9ce2acecd@dxdmail.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3M3QpAQBBA4VfRXJtibMSryMVagykt7chP8u42l
 9/FOQ8oB2GFJnkg8CEqq4/I0wTcbP3EKEM0UEZlTmRw2rU+ZRRkb/uFcRDdFntjkZnKUVWbgh3
 Eegs8yvWf2+59P12NsYtpAAAA
X-Change-ID: 20261224-gts9wifi-enable-display-3047c27943ec
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798147453; l=906;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=YxmES0vL9wkcprDtgbllJ1jv4m3tS9k5ibdOn6Lyq1U=;
 b=X2QzH7ToYyO/EcBqbY0xlA0/TWuUuMC6fRlf0DRjmX73+hJsLqqTjM9DA/BTuuWSv7lyoEp0h
 zC+Gi5SdUxSB60VGtetGwL25z8M+A0ybayfWw46jTe5metXGvT9ZbEo
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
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
Reply-To: nacht@dxdmail.cc
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This enables the display of the Samsung Galaxy Tab S9 Wi-Fi. Patch 1 is
for drm-misc and patch 2 for the qcom tree. Without patch 1, dtbs_check
warns about the missing vddio-supply in patch 2. The panel binding and
driver are already in Linus' tree.

Tested on the tablet, including suspend and resume.

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
Nizat Mikayilli (2):
      dt-bindings: display: panel: anapass,ana38407: Make vddio-supply optional
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable display

 .../bindings/display/panel/anapass,ana38407.yaml   |  2 -
 .../boot/dts/qcom/sm8550-samsung-gts9wifi.dts      | 68 ++++++++++++++++++++--
 2 files changed, 63 insertions(+), 7 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-gts9wifi-enable-display-3047c27943ec

Best regards,
-- 
Nizat Mikayilli <nacht@dxdmail.cc>


