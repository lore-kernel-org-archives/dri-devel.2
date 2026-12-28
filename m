Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31ED5606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIVdP6h/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 922C910EFE0;
	Mon, 28 Dec 2026 17:27:49 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D977710E76D
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:27:42 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4f16819c856so976549f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 09:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798478861; x=1799083661; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xZ8svOEuymoyS48hm4YjhrAqhxbD+i3M21kyKUFvH1w=;
 b=fIVdP6h/yX8N7DxYTPTb9VuEjc6vXQhOVDC6G1PWnn34JxLJbWL5oy8chaze8BHK1M
 Q3TB6bRXjy1j5d8ShfcXQTPLZL3uNCGlK0Q9c/Pdvp/dXDn4vh5XenMK89MnQtbpr6td
 4XutRQe+mIcMv7hQ8BA4K3Appwm3uLu6KEMFF5D7PXhzcP+Ui7Kl2ZkbvPZhm+m4glyO
 5aPFSwoOwQzvDt7u8/b+9JxNhSMlWTa/S1xrzY+PWR85giUe6Y4nq6wiKUIloMRb+xZJ
 JkNaxFqLcip2JDn8Y0qnh/Immz6NlM5/00GA64G/20FmWAzvv2E+LUh6ej3YxCf0Jy0P
 9IrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798478861; x=1799083661;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xZ8svOEuymoyS48hm4YjhrAqhxbD+i3M21kyKUFvH1w=;
 b=fCt6BturUYYODEozgA7kbP7e8SUOud0A1tEm1OIx5JiMuZJah8qa64Ikc8W2SSNePX
 yhhUtFk65EjqUnZdy8RSc/byc5WpBse8Dp1I9ldmTrwTpYTitkNz9zFbG6I5RZIgkEC8
 Zkgn+iKQc2UU0G2xILI7pTh8yT6wyODLodHG9/zX/b5Y/8MaZm6vZgH28c0cgpuPQubV
 /SQS2IfkXVoPkZVYkU8fldB/CFVX1ch/L2OvfUi4BrBp4MYlEOQ1bJFCOE+Akjien7TY
 cbyVmQPJtCdoUsmt3qgXLr2j/YSRnnyjAFOJFYyY14F/B2UmB+ooSScbjxwvnV2RYtqS
 bNAA==
X-Forwarded-Encrypted: i=1;
 AL+hErEMMrC7Y/wttzho46CUgMDCbpmp/sT/JtaRoZyflek1r+9L47t+8V+AbpuUGY9EZHf/WHou4r5JGaM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFrjFuxfNJw4iK9WWx0NgfKRj8/yq314aQYgN8eUVi85qiqS/q2
 9xTKLWihpYiv2MUtDvMw9X8dDOwnSn7tOXLmU5VMMRfqjKMyIdIWiI/0
X-Gm-Gg: AZFdTZf3X79kj+2T9o5cCzMB3rNj20C84PDRBR8PmjaAesgZ+LRIdJ2ahvDJ6AB9dtj
 ebOjpp0RbKZdFzxjytVkK0kHvx9YWA7/sOc76xCpoW3uCYnwXS5j/OrtjYjcTR7lo90L+QL2PdO
 s+VGvdY8XGi5Ch98j4I1Whgp82z0y/qgRmmxpM8s/SshdL+gkf7Ar7sLHZiFfGlGRtnClnK9f2w
 4PyuHjpcp74FG0q+2QULxk/mdCgvw+7yUG6a33L6xuBs2XPgXGpuNeyVyfB86/JT00lSCDnSJHs
 hagCsubx8QC0+YHhYG9xZane6bmZXVr+2j86UcBI5c0PqpweXPo8eruKGlPlbkYMalK3tt8ZJCK
 lwH5D3MTqDvF0ZyH9RoHhwkkEjnS5BzSVyYUP2TFatsOdOwdhWEXrPZ3+Ub0HX/n0Ivt0Umnvpn
 yfeC1OBwb/ICS7qxrKd7OdkyFFsus6bXSbkkbwysrl3RtG+5ipz32G+FwcAlsfZ8ZeMMmoWkd9F
 DdCy62f9lQB2QZKEGhO3pKatvNHGb85z8aZxwfh8Vr/sr421oNCl/wZL8pUCfN0rQfy1yqYKw3N
 TfK7d/MqHdhk85ikCLnPP16Lk5KEIkjfNrCWAu7VY1CqjeQs2GeI477WMrwn5JZeAHWD0LlKYGg
 0SSmT8un+KuW+y6bjb5lx+toDikT/ET4dS41k8btAkPYLYxf0Z8M6ro3sYXQkdsJY4h51Wjae3h
 CdWm9GkWAC/Fu0Eq8dQjsxbNJH
X-Received: by 2002:a05:6000:4702:b0:4e8:eba7:5058 with SMTP id
 ffacd0b85a97d-4eff7a218d2mr33838618f8f.9.1798478860669; 
 Mon, 28 Dec 2026 09:27:40 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1392ffdd5sm39496686f8f.51.2026.12.28.09.27.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 09:27:40 -0800 (PST)
From: luka177 <lukapanio@gmail.com>
To: andreas@kemnade.info
Cc: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, deller@gmx.de,
 griffin@kroah.com, junjie.cao@linux.dev, mitltlatltl@gmail.com,
 dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/6] backlight: aw99706: Add Awinic AW99703 support
Date: Mon, 28 Dec 2026 18:27:35 +0100
Message-ID: <20261228172735.55206-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207194548.065fdfaf@kemnade.info>
References: <20261205131601.37d78f97@kemnade.info>
 <20261207194548.065fdfaf@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 19:45:48 +0100, Andreas Kemnade wrote:
> So the initial state problem is already part of the existing driver.
> I have sent a fix.
> PM extensions can wait for later.
>
> So this all is a
> Tested-by: Andreas Kemnade <andreas@kemnade.info>

Thanks a lot for testing on the Kobo, and for the fix.

Your fix is based on top of this series, so unless you or Lee prefer
otherwise I will carry it in v3, with your
authorship ofc. Then I can also read back the enable state at probe
in the same place, which sashiko pointed out is needed once HWEN is no
longer toggled low during probe.

Agreed on turning HWEN and the supply off while the backlight is off;
I will leave that for a follow-up once this is in.


Thanks,
Luka
