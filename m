Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0540C606A6AF
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 21:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoEVFx6Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C9DF10E603;
	Thu, 24 Dec 2026 21:24:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A5E510E5FC
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 21:24:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DC554446AF;
 Thu, 24 Dec 2026 21:24:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798147455;
 b=DxkN+gr62HTS1DoKvXPHL7bbLejo6lsxITf6nvi2A4VcXHhvo3/Y2aAMZyVhKKk0uljN
 076z19P2cr3qNkea7w8wkF1rQHCUNw0r9CsMWvIfV7IlrWsYxU1hlKmRh2e/qnuvFVH5B
 iPLcBwN549IV1TVwGTH8WldfVUdxYK09edciMENlHrxc5/DH+Ws2OdGwOoSntwt4ZXSoK
 vWNh5zkd27s1N7nPDU1zPuEOcuduuW2Mc5EDtu8JE1Rw+sQxADgkDqWOU6znQ6UPqEH0o
 jeV4VTQnqm2YCsl5U0y7iBCpd4u3Y69WcNVDSaL5zVhA2guPI2+oxSv2dNNaQMJH4Xw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798147455;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=yRPBMKGqfZsTu7eqTe3Vyf0GwPT2vD9ZxjPp5OK7hXg=;
 b=ML08nQ+8cwW04N038wCkK4JY3v1i8EXQF+jNxt5GcMHTZnHELL/PihXI1x3TpYcGzK3I
 04ixRV688ldZzAQjkugq5fm85Z2E/QHLiIkLMHBVU2triWtCRmvX0CEqyW4Yw4e2og5qY
 FmA5Q/jxHfvSH6ApJEGMzOmSlB7B9+XIVt5+UzBwMy1ccvsYbxaT/cGC6QuHOFTXynXfR
 2K+NWSSjd9MKiRNa6Nnmo+wyArpvgkyclfhLXKpumqboBf8erGB5irB3MvVlyx2dp8j3j
 jmEagEOm5iUgAu2pszeu4HZXro1fv0ThmBMsjdFR1zNXZFioaDSp9gJhGxhCrRQiGOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 455DD1F000DB;
 Thu, 24 Dec 2026 21:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798147455;
 bh=yRPBMKGqfZsTu7eqTe3Vyf0GwPT2vD9ZxjPp5OK7hXg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=FoEVFx6YIVMQlztG18WzdJYO4wm+XcsAEkqF1Njfkf9CtGKsqJGAmFCFD/5r4sMEF
 w6uO56hjTOTnvcd6JHBiJi1GaDg40JnDrEmsrYUrfcx+PxDqSihsWG44cJHvBpEoCx
 4sL0A3FLoAJGEC/TrfJOB0JpFzL6Un7raV+OANcbQFZB5HXd6ufN668EXEOUuDEPfZ
 1Rnm1RUSTCpy+sIDP/aXR4IzgoqGGCndQSiwPkvcOmnam6JQrRVSBqVdV4AYeNdCNr
 ECHm/5fHJMQO4BSgVIeZ4bZvAnOXnzM6yXRDIUFO9tTGHChYZFtCY+XG6YDHmOUmb1
 xnn9v0S8CfbNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C608D576BE;
 Thu, 24 Dec 2026 21:24:14 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Thu, 24 Dec 2026 22:24:11 +0100
Subject: [PATCH 1/2] dt-bindings: display: panel: anapass,ana38407: Make
 vddio-supply optional
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-gts9wifi-enable-display-v1-1-59c9ce2acecd@dxdmail.cc>
References: <20261224-gts9wifi-enable-display-v1-0-59c9ce2acecd@dxdmail.cc>
In-Reply-To: <20261224-gts9wifi-enable-display-v1-0-59c9ce2acecd@dxdmail.cc>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798147453; l=1151;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=MvanjpzJhie1zyJAUeG3J7SOadrTeNRgYB7r7LKqe8U=;
 b=oz96KoP3Eqz2RfdwNxnq0S7eWRoVH9W8VEp1C/gWEIWYd9bEJ8ZHuoxl7U3Ner9lJ3p+SMdPR
 PTZXm5jpu6VDZISahU5lvKDhhFS2B9khO654ceSpFki2TSsEuATPDND
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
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
Reply-To: nacht@dxdmail.cc
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nizat Mikayilli <nacht@dxdmail.cc>

On the Galaxy Tab S9 Wi-Fi, the panel works with L12B, the vddio-supply
in the example, turned off.

It is not known whether the panel has a separate I/O supply, so do not
require vddio-supply, and drop it from the example.

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 Documentation/devicetree/bindings/display/panel/anapass,ana38407.yaml | 2 --
 1 file changed, 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/anapass,ana38407.yaml b/Documentation/devicetree/bindings/display/panel/anapass,ana38407.yaml
index 7811ea355026..78de96074074 100644
--- a/Documentation/devicetree/bindings/display/panel/anapass,ana38407.yaml
+++ b/Documentation/devicetree/bindings/display/panel/anapass,ana38407.yaml
@@ -36,7 +36,6 @@ required:
   - compatible
   - reg
   - vci-supply
-  - vddio-supply
   - reset-gpios
 
 unevaluatedProperties: false
@@ -55,7 +54,6 @@ examples:
 
             reset-gpios = <&tlmm 125 GPIO_ACTIVE_LOW>;
             vci-supply = <&panel_vci>;
-            vddio-supply = <&vreg_l12b_1p8>;
 
             port {
                 panel_in: endpoint {

-- 
2.56.1


