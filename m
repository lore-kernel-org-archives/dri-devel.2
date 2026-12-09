Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EFD606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=tEv4iP6C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE64C10E897;
	Wed,  9 Dec 2026 15:03:25 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3088F10E897
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 15:03:19 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796828597; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:JS5z0NX/8EU3e4fy198C7pUdURUi
 qjgFpu28bbJfcGEoF4eYsUCtrNectODGCszl0mWcAjXl8wZCCX8vbWtzUn8OxqvCXR55uZwZARA
 XjOj8ZYp6oDeP1uyR/173il2ln4wJY2m/LfhG5vhO7VT7A4wyQyvBhtFY1YAkZ5aoFuafPLsnA1
 Ma+rIvd+sn6cA94H/ScQRZP7xflPf1XUdZ1Hyqtru1e1h614cAOzW3bpJ14sR+86Gj3QQ/3laKC
 e/FLoJL0i2ZUMgCa2p6emeqWDT1G/wLGrVLlWvP6gUWb5AFJzTHxzzhYDAM6rJtr68vTirLgtzX
 KZXsk41Dt556bQ==;
Message-Instance: m=1; h=sha256: Xut/W82lIRt2SRUgRiKM0N7QzyB/ViyPBo99cFqp/mM=:
 D6Hi30uqLK2YwMd3QNFP2rBFren5uFif6iYQcVGUmVQ=, sha512:
 VI6j9OcAEmOw5AtCJ+YTEZlTT0DwcVYXLWcE/jIgQKOteaQFGEbxvKPJT7WOq4NiUEI14Jav+DcTtRrshHUbYQ==:
 B37BxWOi9dd4k/bfYSS+LDkziZNovtfXWmskD73h1ihEiMQ/SiKhYuGQ8mVnDHH269RaoWs/m/K2ZPyMJFsfyg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796828565; x=1797433365; i=deller@gmx.de;
 bh=aS8lz3IkjCohz9s8TCQnJgb1m19SohgtDLsLpIBfcDw=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=tEv4iP6CsNNlndKQyxUAhGpM/CgQ9zMOOw06Bu8vKY0B1t1038HHPnDpoKl0qSE1
 KuF7XgISkoleExJNYzvSEjAUHlUGJq9u6FzK17IMErcNv5cqf6me/lM9nkLShYsmA
 Qiq/kpSQHws1thLeKJNAra/kKDKydIfpFZdD6y7Frk8jqjFkgfRXxxgvhcc2oIkLg
 0Aj2nX/jPCrfoBANPbnjnrcFzBq+d45KSXSPkGWMixA/dFOKcItHfTFzxnaumGVwi
 MbwBhO+C7pVtb1LCL0/b8++4lXhs+CaGt20TQujiKRb2fuFqQ1fCI9bcmT82pEwJQ
 Ff4S6vpQ6CSnlOVQPg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MUXpK-1y1bW83Urg-00KzCP; Wed, 09
 Dec 2026 16:02:45 +0100
Message-ID: <0b0feb36-bff4-48b0-bbfc-cbc0231cbc1f@gmx.de>
Date: Wed, 9 Dec 2026 16:02:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] dt-bindings: display: simple-framebuffer: Document
 mono format
To: Thomas Zimmermann <tzimmermann@suse.de>, Sebastian Raase <basti@sraa.de>
Cc: Sebastian Raase <linux@sraa.de>, Hans de Goede <hansg@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <cover.1793758480.git.linux@sraa.de>
 <258a1228601ab9b5dbb8f077dacf61121b641f15.1793758480.git.linux@sraa.de>
 <8a697d14-18c3-454c-979b-7042f16c66ba@suse.de>
 <20261116030028.32753ba3@ryzen>
 <09f87f93-ed1d-415b-a18f-6eb74e5db63c@suse.de>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <09f87f93-ed1d-415b-a18f-6eb74e5db63c@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:1gk+VzfzIcV1X2gdZ4/4vj+0XTXPo+7Ul94Jad+EIV/dnl5ASfF
 scp5Vacd1eYqeRCb6B2pw8E/5BLndL8zmSULas4wj2Mwz6j0OVh9cactjpcBKpeIn8Dk6M+
 H3GNBzB0R+9YAT5agZYzPsCoFxFtY13qbvUQ8xG3tCk4MyWA1mj3qC/Uq+t8Ppy24OqKOye
 VKtkbWoowb9IOgh8k/YyA==
UI-OutboundReport: notjunk:1;M01:P0:2Odz24s+x9o=;SnkSlJdjRbzC3IBim968BjMHjZk
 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
 jX3GY1eJ/fwqKthdjXRj8=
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 10:41, Thomas Zimmermann wrote:
> Hi
>=20
> Am 15.11.26 um 20:00 schrieb Sebastian Raase:
> [...]
>> If I send a v2 patch, should that be a follow-up of this email thread,
>> or a completely new thread?
>=20
> What's the status here?  We're getting closer to the merge window.
> Either we make the change now, or remove v1 from the fbdev tree.

I've dropped the series from fbdev tree for now.
Please decide and come up with a v2 patch which I then can add again.

Helge
