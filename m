Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AB1606A334
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiAxknsA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4290112732;
	Wed, 16 Dec 2026 10:27:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8647B112702
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:27:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4DA5743232;
 Wed, 16 Dec 2026 10:27:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797416849;
 b=vzdIRVIPMA+4Yoo9CF8ZZef45+K6cWmTeLk64Qn8uwvbVZunLQcPHpF7tgEsigPziNjQ
 1XY9rcI15k00XUwcnXHMdal0MmC/PnsLktFGx+Cl7UL7KkVNvaD39pdsAlo4ZKJ1OXpJz
 A2q5YpusSFiIaA8r4/M8hYhMIwzNAAotbGEOD/FlrDzjWHwU/oLuxradvosRUtObrxLrj
 FWmbxql3tXTcL1VBdDpw4T4nW2/7XTuw8QHavUAPC0oJSnQUJDJmzEfMZqqXAXBR+6jpE
 Et9/gzkibHIVnfG89kwWk/YjTsyAFfVYNMu3ohXOBM2lIjTSe9ptOGJkmJDjT9uotsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797416849;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ExqiKEB0Fqspxqf30fMDfBByjSNfuyC1JtUh8lvm+gk=;
 b=bf9/reyExiD+Zj8mwRFQyIH2wvY0wjSXTfc/GDiYb2lj+V9tXdF49WJqO35fTazO/HGC
 X6KQ3ZIVpg8FRRH85v5//0ejyBYMSisSEvES9nQyFEehKR/svBnwfUmDi2Zd9SXvrRRH+
 s/rswg+iBee17U5MB0KoA1FMV5nRjstMXLFdwAL3dH3ofXNjVYaX/APihWdGxBnzJFNJB
 WK57D7t8YEqrDsSq2AKOZRbqRwS0jtlHTCMYOGIT28NNCNhJD108f1kezi708l02t6w9i
 FzUwJ65V6C9tmcCE3630Gj3HvR8Kzyulu4jzIOwXLk/KzMdy6kUCmy7gQZbrA2DVjng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A5B121F01565;
 Wed, 16 Dec 2026 10:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797416849;
 bh=ExqiKEB0Fqspxqf30fMDfBByjSNfuyC1JtUh8lvm+gk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=KiAxknsAT3QExk2ysHuMDuWhGeVqk9N9mBjcUHhWI0lS7i+Gl7mp5clGX6UOXCq8c
 SUtDKqXp54KCIzJzzJA2gZNQGrOnmCadm2qnzK1AjRC+0feqTiXjE5Gocvu+kOsP74
 v2CxDSk5SPMHRZzgyGxTtuR2L/mSVqyp3e0vcn7wJt7RpWtABZW9c7D8foWQiy9Ovi
 vPR+BMX3fvX+Qd0LNItz7woLrJVDuwX6LE83W8FVGx5XN7iMWrnf2pV5WZ6LIAzkum
 eVJ1rQ1FQgJvobSmpQzTq9KNz4LhWUo4zpiH6z13NTQtgVQD+UZ2DB6WRGBsscOG+c
 /iUNJ26ATRtKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 39EC8545FF;
 Wed, 16 Dec 2026 10:27:28 +0000 (UTC)
From: Maksym Holovach via B4 Relay <devnull+nergzd.nergzd723.xyz@kernel.org>
Date: Wed, 16 Dec 2026 12:27:03 +0200
Subject: [PATCH 1/6] dt-bindings: arm: qcom: Add OnePlus Pad 4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-iceland-upstream-v1-1-2476ee171ea2@nergzd723.xyz>
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
In-Reply-To: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pengyu Luo <mitltlatltl@gmail.com>
Cc: Markuss Broks <markuss.broks@gmail.com>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Maksym Holovach <nergzd@nergzd723.xyz>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797416846; l=750;
 i=nergzd@nergzd723.xyz; s=20261216; h=from:subject:message-id;
 bh=w+Q8ucemJe/VQ5PJPgEguKs5hTGN4yNP3imBOgrRLQI=;
 b=tdn/v34KPO5/xyVmJbzCGNM3LQ3bUcpq7EkpN3GvXcYZMAAR7IVIhWwLWVp6xCMYlPg711xX7
 y7HIE+JQLW+Dw6wcV0wtNDbTzZseTJtpDVYNOpLndHRj62SgNwngCNy
X-Developer-Key: i=nergzd@nergzd723.xyz; a=ed25519;
 pk=l4Kv6d/WWY9ktcvzgtfrNUijHOXbS+pA96S64LWOISc=
X-Endpoint-Received: by B4 Relay for nergzd@nergzd723.xyz/20261216 with
 auth_id=1896
X-Original-From: Maksym Holovach <nergzd@nergzd723.xyz>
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
Reply-To: nergzd@nergzd723.xyz
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maksym Holovach <nergzd@nergzd723.xyz>

Document the OnePlus Pad 4 tablet (codename iceland), which is based on
the Kaanapali (SM8850) SoC.

Signed-off-by: Maksym Holovach <nergzd@nergzd723.xyz>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..8153a194f275 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -197,6 +197,7 @@ properties:
 
       - items:
           - enum:
+              - oneplus,iceland
               - qcom,kaanapali-mtp
               - qcom,kaanapali-qrd
           - const: qcom,kaanapali

-- 
2.56.1


