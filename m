Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CED606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 13:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVaos//3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4689C10E00E;
	Fri,  1 Jan 2027 13:58:02 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8AE710E00E
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 13:57:52 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-38ab8092b33so13213291eec.1
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 05:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798811872; x=1799416672; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PwIbLfS3qGtsNi4QXbSjGEVuY79b6bJxrWMEl5SXcQw=;
 b=GVaos//3fpjBNIYslTfF0H1rDwmgCwIGapEdByYfyosGJTdXLLS71g3XP4lEwB0lIz
 UaPhlo9DxBnf7sELuY2lWz2/owTuHP1k6r4TBAdRzfVM2lL7QHmew/nXVi1PXAhI+pJ4
 nLaRyHtFRKJthHaVBmz77a8cTWi1eiKV4wIStM5mEVCn4vaDoalVrGDVpdMAB+c7bY3S
 KHfyX/+qWa4GZ4SsiL9jhn+FUlSpYdqvDb2SWR6exuF6MOgjbdzsXYUL6mgg8KC+wVl7
 kY3O55ZVPPUIIY3g0Mk20pxfrJ+Rc3LLTBiC5T3eW79Wm0leCXcIHmv/ef/PFrmsx3sO
 pU+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798811872; x=1799416672;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PwIbLfS3qGtsNi4QXbSjGEVuY79b6bJxrWMEl5SXcQw=;
 b=tLXxHzSyTaO26j3GnsgpY8+SIrl480cTdKIMHmSwAMO7adrf5niUKfGwz+CTxXP0C5
 NEex1o+HvYS3DFNbzyyIDK+y+9kFHXNssnFA5/ACIRZMKVwXGS8cZdbMMnxpnCnIG3x2
 hk8wYeRSm6ldkWIeGDTnxr78Ih2FufR00+G4xg8ml0wBMFvSo9gOOgAYaOotYNqBV6HA
 2Eohl098YYvUFZBrNv19MeEPjPAbkV0vUPPHhWZqSfUWelI1hz0JC5B097TvwacT+GaG
 yNJxBbFa6n8AiCba7wp90F9BXkz5Epf80jGbMdFXwRxtzptFauG+97QlYNR9dvIPBoIN
 AP1g==
X-Forwarded-Encrypted: i=1;
 AL+hErFcp4VDTIq0G0mGI6XmojuV4fT6PddB21RnFXoD/29bSPe7q/5nBeSG2YfYV4J/BdqaPoUz6m8AE9o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFSyaT/y5G+2jDhzjJsCc6L2+NOcUfT7VE9I9HhezzBYQZjLkXw
 AXZ+VK47nUSGyyxlzaUQM8tLWXW1p4BQzvuK58aksN9GjanEUXmCXJo=
X-Gm-Gg: AZFdTZel5TBayhlsfAN0RNQfGe2SXVIiC7kUC0osWkHVJdWxw4kk5C3hHYtZ4ox4pOr
 S8Ehpj7ce6gxj+qLT0HQu5zAv9QOanytys6X5Hi27lus8EWvFZrWOBEDlTkoZW0YU4oGmBrK6Bj
 fh/tdP+3aqWM0eHjNjjVILN1Yt7onZ/dzzwtzPfSOjUwlP+QJL40s+jg6vyptQN2hSE3EgUcf2i
 GhkHh593Bm5uXmpMrd4bq9NwDqpaL8S7zEAvj1J8Eu0O5w58FXBv2HGBLXA7YSUdEMJkf0qdkUF
 hZihmyF0lcLqGVwuP6W5h3TnJk9J8oiNGeRPMGkwj1PLAMNDJUOFEP5DGFhiSnTqgSDNrw181Hh
 oY7hhsGyY4NxBUBE7HUd3fnEThFaNdocaYtAgYJEXWl0yFu23o5R6wt63/riUIm8+tWTNOpH6jY
 F0vsmytI23EjIRPPpXEvuSZaF7Fh5VdzPn0z2KRszv1hzq0BaSFiToguvGnx/vwMEHGCcRL1aH+
 tw++h2UMIlNRIs11HwzYwpvMtzJqjZ5leQJzZZR6GgOcQFQzv5j8Pf547Wo4b9ek/oAfz5K9Qr5
 X53zBUlG/krTxomBZaLWWAgpuAtZLViV1CG+KnL7lshWQSrLaHyEw3SXisa+Sg==
X-Received: by 2002:a05:7301:1691:b0:38a:a854:b6fb with SMTP id
 5a478bee46e88-38b2787ec1bmr48242272eec.10.1798811871890; 
 Fri, 01 Jan 2027 05:57:51 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c452cdfcaesm105372053c88.2.2027.01.01.05.57.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 05:57:51 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: robh@kernel.org,
	tomeu@tomeuvizoso.net,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 2/2] accel: ethosu: Use a soft reset on job timeout
Date: Fri,  1 Jan 2027 20:57:44 +0700
Message-ID: <20270101135744.637440-2-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <sashiko-outbox-294712@kernel.org>
References: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
 <20270101122322.637080-3-congthanh.ml.2509@gmail.com>
 <sashiko-outbox-294712@kernel.org>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 01 Jan 2027 12:42:07 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can ethosu_reset() race with concurrent pmu_regs MMIO from perfmon
> ioctls?

This race is not new. The current code power cycles the NPU without taking
perfmon_state.lock either. I'd rather fix it in a separate patch.
