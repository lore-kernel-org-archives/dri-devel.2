Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8C2606A689
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=uZnJBMWS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4354B10E042;
	Mon, 28 Dec 2026 10:20:20 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1EC310E042
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 10:20:12 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798453211; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:XDmz8iIX+D94Uxj7gBOZL7ZSKE+0
 pOjRB0xqbQqKj3ZBJ1lpk/Ijh81VqHzIZWnPT8q22tNVibpFy8fLiGCVqmXaHMZeWQnKtX2mJSf
 qauG4IUlambH+Oa598jvmfOjoM60mWTbxuaOAr68HKLgSnDFGtn1qOuSCFrh0KBDvCMn4Qda+g8
 6QAIcSY7/gpRBOE1DhtnqQfphCRm/4DAn1QghAM3ZGwxqw5DtHp/HKF9DXRRSWOLuezM7Pq9jlb
 EElAn5mEvqtajafv2TJWOm1WWIA4nsKfR5DxxxC8xoAJpLL2bfo6vijpjOXsUfnd+UMmietNrmy
 1T8scGfWAjgyvQ==;
Message-Instance: m=1; h=sha256: qcgBFuiw+c+thb1fmNrgjc2cRIJzqHn8j2aN/hRVxmk=:
 V/386fgBYyVuD1CWhAnolZMDAeTNlp5UVpm1KjFY9Vw=, sha512:
 EsQ0BmHh/fuijwI5Dheo8YKORZ6B/b63qrZew0Vpwa9DA3ge04zzJf9Sw2RIYkC0Is6Q3+/18PmeGmSPRtZ3CA==:
 rA3pUuIs5KwVoaIrTCmEDA8jENd3qUIHjen/hVO9UuBJv3KKue2GdexHj55LErJepjtvJhrYBoY6ie/TkvYbYg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798453209; x=1799058009; i=deller@gmx.de;
 bh=V/386fgBYyVuD1CWhAnolZMDAeTNlp5UVpm1KjFY9Vw=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=uZnJBMWSCeKVNMuKs6NhgY3HC531tH8ZD28OC9NnNork1aRTeCy1aOuE2bs7FFb2
 W6DO8UaKToRSr3Og+NZcW9PdEm7TNWWM7B7Ss19f3cnOBll99DvqmQN+YsoL0l5eE
 kNF/x9YI0BNczldMGqFSlIO2IwRB6fi06mDX26J+KxA2sXOsa6lxnzrTkCSCpRvWc
 7ziH2CnPQOrDPBkt97weaVVDpBKjFAl1UdQYxv1D8xMZwtEqo7feQbZO8JdWciynz
 41veOlngZsNmH++5dTsDNEE5tt0IdOe+8Cp4XMyTw3UmqMxnXPxCzpH6ce03el8C3
 SuWiLRsTvxKUpvVukQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N3siG-1yQIH12uCe-012yfy; Mon, 28
 Dec 2026 11:20:07 +0100
From: Helge Deller <deller@gmx.de>
To: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Johann Klammer <klammerj@a1.net>
Cc: FlorianSchandinat@gmx.de,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Fix a dangling if clause
Date: Mon, 28 Dec 2026 11:20:06 +0100
Message-ID: <179845318000.11438.12936843894850829980.b4-ty@b4>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <5c88b825-0f9a-4d7d-aa0e-ad029c72d467@a1.net>
References: <5c88b825-0f9a-4d7d-aa0e-ad029c72d467@a1.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:pYXheiqHDLnpOrHW9AL1zmpOFUo8c4gNHK9y2c7EQv8133UWTUs
 JMyd+dEa3QlxXLuqS4AabOztQAyk6dLUVXh+8rzghpvI3JcusE7a5QNNiECzZ+ZIbuaenkE
 ye097yXs9EBzY5cKzXQZr15h+EdB0TAyU9lRdzz9raEsbeEaNmw5KA3hn7UQ8HtOjY/a4jQ
 gT/gy3irAQN6KONFu1Ozg==
UI-OutboundReport: notjunk:1;M01:P0:jEAex4r39UA=;T4ysiK+ZBYOKpJH955onr+WBs67
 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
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 25 Dec 2026 07:22:51 +0100, Johann Klammer wrote:
> This fixes fallout from the previous patches.

Applied, thanks!

[1/1] Fix a dangling if clause

Best regards,
=2D-=20
Helge Deller <deller@gmx.de>
