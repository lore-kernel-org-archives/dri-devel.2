Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E654C606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gBTTPBZx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84C2D10FC1A;
	Tue,  8 Dec 2026 15:44:13 +0000 (UTC)
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C913510E002
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 05:45:13 +0000 (UTC)
Received: by mail-dl1-f53.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so3024511c88.0
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 21:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796535913; x=1797140713; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sr+X60CFFgSPCJKNPm1Et+UKJNX/ECxPjYoJHeXI3KY=;
 b=gBTTPBZxSbYJyJtUDKxwHWJwHH9Eike0s+7J9TPk2hRSADFObIzY4zLteDGD2nmXxU
 /mIb2ejOpqK0qbOluSWGgvNwmvcILkY9iBMlPF0YgGfgbBRS3Hpa23w+vj/EGMEwYRwW
 4X01zKzc7VJyEu483t+FzhCc93o5gSG8IYdLHrQba9mhJfp5t72OysYDoXMigXfLszsd
 P3kKmBNzIwYpccUXcywDBrh05wshtVcfVoqIM0eY5hec+C0aWeHG/FkyktnVzIPn5paj
 hca/ZI9cm2lwSFvyScA3oijd+4kddGSw9tx/+2j0KThDuHHwjxliLYYjE6T/DkxbNVf7
 BAUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796535913; x=1797140713;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sr+X60CFFgSPCJKNPm1Et+UKJNX/ECxPjYoJHeXI3KY=;
 b=z91wYcXVay9T+X00rlHWM9BY31sYzHMXmYS0ZXq23+S7Kf4Cch0TeLFGQ5jBx3G3x4
 GtzW5t0VrTo7kJpxYED/lnaiky7OWBJ007qhJONPNp9MNEn3gG0F9aczOwSW34621pIS
 Y5uUw9nDnkatbYlV6LPjwpz+5Knr+IZ45OqaGwDNgI5MWv9otQSEePjraWNbZ8f85Xyi
 ZBJvUHmlwcN/EhEFMm8JkG5CZLEGTEldycaXg37UpE/d7FyUkdXeoBJ2SPCLvzIvJ0Lp
 Evnk7liEHMG630JgOPwv8VOpKpaVD/6EO0is4qQ9VTBBo2EqTf6Kc/D/ybbBr0UVvcOC
 j8MA==
X-Forwarded-Encrypted: i=1;
 AL+hErFHwV18VdOIfz3dA2OaQzuoDmug/BvVagDyb5kU7HxqtZ+fqaJqw1KZ0Enlet5lXttAGV1fQAvxLsY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9M/lL7Cvr0YR9ZfEluUUgrzp6/KjdmOn3CB4qGIaPQ1OlXJ1FW
 8x/5Q3gya24dhcuvyc3/87cgb4p/MQOT13nAJDZ2o3Jed6ErXw4AUNZC
X-Gm-Gg: AZFdTZeQj9MscwDAy0SyIjwk0d3LrnI7fLuZAddXakNp9zDjA3Xqgc9XkF8Zwxhijve
 T0XSfsNrf8LvETAy5pk6mbE35cgs2S0VPl0++Yvg+/6EN9OK3P25TBkyrIr5a6B1uPqzPGltnNo
 NagY5sarxyPetRRrQ0X02mHn5XD7rimIgGp8FFnue+zpDnusknjrf7AmFIkpcU6bA5qxhLXn9rG
 cD4Nirm1r3g1uTCRf+duSRNLw9PGH31oa7t/ic43qdPcFNYy7Eet9Q+J6B8pwfe9/8EngSec2lg
 GpUfUBwvt2LA64g9M+A8jEFu2k1LbSHs6MGZS0dmHcAxXj1K2+612KUDZVjcIT/hNqlNr+uuOFe
 TNC5TdCfavnpkXlFeqWkucyMTKsrqKI1wwteZzBARUzm9ZTV9tlR4/ZfXv1wpAgWx3zviMvlQ8o
 /hITzRleUGK5Htp7s9OWqrAIYe08zkw2nNZByj9pxdSkZHOLvS/MnQ8e/vjyBITsXN161VeetL5
 c+9Y5VFyOWIXr5p6qQy48+KKtHiWvgphQYpbqjyjdJNUuDJfXJPdVwFZOMdS1z2K5hDrrqn/sLc
 +7ASn/Xn/4FaXmkHoI/zgyB6QXibfKHwpC3b4pWnk5ImPvp9dLAwqDMsem2YPVHd3wUIkqzBd1f
 Mha1Z+tMPdL5Q
X-Received: by 2002:a05:701a:cc82:20b0:151:6e80:baa9 with SMTP id
 a92af1059eb24-1b5d70c4fc1mr6101643c88.12.1796535912972; 
 Sat, 05 Dec 2026 21:45:12 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6480265sm23377865c88.14.2026.12.05.21.45.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 21:45:12 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konstantin Sinyuk <ksinyuk@kernel.org>, Koby Elbaz <elbaz.koby@gmail.com>,
 Oded Gabbay <ogabbay@kernel.org>, stable@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: Fix timestamp record release on reset
Date: Sat,  5 Dec 2026 21:44:54 -0800
Message-Id: <20261206054454.2995902-2-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <2026120513-showman-humbling-e729@gregkh>
References: <20261205063651.2523441-1-praneethb2002@gmail.com>
 <2026120513-showman-humbling-e729@gregkh>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 09:25:24PM +0900, Greg KH wrote:
> Then take the time to do this properly, i.e. do one patch, that you have
> tested on real hardware, and get accepted, before attempting to send out
> any more.

Understood. Please do not apply this patch, or the v2 I sent earlier
today.

I will not send more until one patch, tested on real hardware, is
accepted.
