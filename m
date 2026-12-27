Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70ACB606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:19:53 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F4BA10E7AF;
	Sun, 27 Dec 2026 17:19:52 +0000 (UTC)
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com
 [74.125.224.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6931A10E8F4
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 16:11:07 +0000 (UTC)
Received: by mail-yx1-f54.google.com with SMTP id
 956f58d0204a3-681d866374cso4366927d50.1
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 08:11:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798387866; cv=none;
 d=google.com; s=arc-20260327;
 b=XUHwhX8Y9CGEnOLfh+LeLciK/+4j2QxNkKh+HzWXMRM9CCFpMzDg+aFKA7OEwVMmiq
 36VS9BXDX24yNZw2p3Wh0GK4oIjh/dV9V5wdwYx6eiC17JZWaSxNJbNKxjiItEKFgwnx
 HhWjoSI8TuEITkWGtqqtEDEvrBdJSnP6D3c7rDGKfwMyGfzf2f2iMwqo7moTgHCSi32d
 hsDWBdOaUcVcaT5H6AzkGNEHL9p9i66aYqpFerRjAxDSXUdK3KS6lm4hgd0YCr5cK+Lp
 Pnt8rw+yEvD1f/M1vqGMFzxxze6ewlzQtBKTsaU0eK9zHbi9Ui4/88MSOixeSQaOZPtP
 QMxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version;
 bh=g+KkOiOaXLGMy7AwfgBeeOxgvkOd+v0R1NC8SXbh6J0=;
 fh=6izuTXiR9oakY9gENvgTUZiVLJlSRAQpb1B7eYhE3Rg=;
 b=aCblauPOVyu0ZzNTKFEy2b+RmOZpHU9vo7UP/jfQthV1R/nQaFp0UW3A4OjnLVIi+e
 Te8EdAAJq/ipBR/jEIwvC5hxaD1FQsxDVN6LDYeD41nMstLMllb9ElFm9vHz6wPYrFQt
 53eYLN1WW01uqf8cIQwL8pS/m7QiNzgQSptiJ/7kqlbqLDpGO5QCVNjMseA6WRr5ryoR
 4PwaFk92YMBPncH9kc3favExewMg5AeAxlMvCMZkphEipWd5IdjMqiS6AbU18jZYbF6C
 xYqubNTyLQ1rXPX6jgVEnNV3XEK3cKOF756tgqsGf1ryHYP2IHofbKTzsuJYYtT9yTHd
 UIZQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798387866; x=1798992666;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g+KkOiOaXLGMy7AwfgBeeOxgvkOd+v0R1NC8SXbh6J0=;
 b=mh9DuMupuL3J+xejiixd6BCzzwJRJnB13+F2Dgujwp6whAJdxnM0dRTT7G/sUISV3x
 8iZBCoThnRbNT0ulMslpFtMODcX9+eRJUAE0mk02ODJUFr3AG6iFQTPkFht/9+iO1fD5
 +wqjbeh4/OlH14MaK3gjr3+iAs33CqnLkmYyvlVzjgmAUrNGI3c3FXeVyVLL23aMrFqg
 RZzcHoWXrapjIqyncPNHOpsIOvY+PQ7QmJ354Evv2W5bfAuJbtNsjlJrMeOAyZ2/LlSj
 COj45x99rJle400kEia2O8v3qqJkAJ0jQzGWIIGkmGRHSz7TWAK3doROem6ely8tqtSd
 yu5g==
X-Forwarded-Encrypted: i=1;
 AL+hErFSBSXFxkeZn8TkMUJCgxvaCxINxPo1ejzT9koXYg/oeNnrrnhwcAfZSbBU3y0JrTk7ZqKGdE+Ds/o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHs/NS3GKcC2MNNpnmYMdubqbaoB4QKy6CpgVvRd/1L79zMLJwN
 fFcEjoTk0rw6tOMpZq37FjF3s7NmOUCPOBI8/r0A/tXYNjPRWQ51nREsWeW1HUq3JGni4T8YNcL
 5Z2uTaZjHx7kFvtnq2XiDV9JtyQ6RLck=
X-Gm-Gg: AZFdTZdP/YvzMQeQFLsweEtH2JpUmn498RmZiyMwXCaO56Qu8TunfdmdkJQvFImpe6l
 FK9eIBDMwVG7fLL/ucqO2y1dPuEQ5euOtnAh5vJegB52bKQIRFyA8A9QeKS+s/Zvd4MWkDUD8F8
 UkGPgMZPDvy/rUZdmWcQ93uhjVy3fi8laA/IuDkdtQntawWMX9W2Y7DSBrBN+Gknp5tSOgbjz+G
 J8RwCEEta/UOarBZ7KxwEgo6cO2agqZB4/NYGlXhbJeEDSowryvWNnI5qCk+DY3xfQjkwteHDYk
 84IBU4pRPL3+x6ewtIJiMtdcBDEAsRJ4YxaicEb31zRCPjOTEw3r5BSrmSU+2k+8i1hstODTZib
 F5tVrtP5LacncvLCKouHQUFxVNdhroCTRYJHfL7gN07s47WF8bWGztZuRGwDu/JPozv7sQRs9Lg
 NkNDy4MfUT18uXhaYefUWbrUNpibA4lVF6z8nsuerqebACrw==
X-Received: by 2002:a53:ee5b:0:b0:681:de00:849b with SMTP id
 956f58d0204a3-68208c1883amr4707742d50.34.1798387866237; Sun, 27 Dec 2026
 08:11:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227-bradfitz-vop2-endpoint-interface-id-v1-0-e8f250e11f17@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v1-2-e8f250e11f17@danga.com>
 <sashiko-outbox-289654@kernel.org>
In-Reply-To: <sashiko-outbox-289654@kernel.org>
From: Brad Fitzpatrick <brad@danga.com>
Date: Sun, 27 Dec 2026 08:10:53 -0800
X-Gm-Features: Aa3M54pCb55-CZ-n0BcdxhKtqw42mRqiRu1Jw2MZNuJmeL-OfH8YV6a1zADRcHw
Message-ID: <CAKPOmqNPHzrbcEyZgcbA_0WYfO2xgawy1UMFWT4kDHBU7joYPg@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: rockchip: enable HDMI on rk3566-nanopi-r3s
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
Reply-To: brad@danga.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 7:38=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: rockchip: enables nonexistent HDMI on NanoPi R3S

Good bot. Indeed:
https://wiki.friendlyelec.com/wiki/index.php/File:R3S_compared_to_R3SLTS.jp=
g

I have the R3S-LTS.

I can send a different board dts file for that in v2.
