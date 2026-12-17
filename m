Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330BB606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLxtz7NS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CB1F10F002;
	Thu, 17 Dec 2026 18:06:20 +0000 (UTC)
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BD3010F023
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:06:13 +0000 (UTC)
Received: by mail-pg1-f199.google.com with SMTP id
 41be03b00d2f7-ce138f05715so1066728a12.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797530773; x=1798135573;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
 b=YLxtz7NSrlq5BDyhv3p6xHPluooXUUxECCPgiM1m9vlOFzX7foJXLwCIZEbmwrP4JE
 AWVyzAvNlzenez3mz1ncYU/prdxRFJUz6JkvpoVCsiy9zbyib3fUOdO3VwyydsoRtpcA
 4X2ftTCloQQlaEmXvGsAKr1qDVkMVsggxQlOeQU/vNNmeMmFiudSjakXTSoKHVbpmCVp
 ywmFJoPVifEmP+ext1ey1STDlOYEqVAeViOeFBVZmUDPhheAdTcB6aJ1pZpasu2zxKja
 FzrsaHOuBPTZtfNgVqDMmEXeZB1XKjbFsa6P0v+rZ41mUTt+uEYrOuHL0DZnRGStEHne
 rm1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797530773; x=1798135573;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
 b=0NyYU6eecQJX5cC2exo+AsFsHRFUfN79IBhxSRqsA98v186D7mmXbm4Z2wweLGBWF1
 pinMuYsXs+5okoL94DsIKIqkDxsF1H4i0633Q8u20/68/HG5O2SU/SUq/B7flCthbRKd
 QjI3Z1XqDiBhSHvDDlcjovdKTQwWT1k9AOSdJXglYLDk2jOEzWIt2tFggy6QQ/Th2bl2
 I9NbthJZ1wD/VMWGE7IbsQWLBqBuKC2WTeUT9zabXjVgKEoYF3HZSdtHuk885U5VH1y0
 rOF0ECCqmpA+nzYw454r8ARxZXTp5Rcc3lgmEEUlXPhk0Ej4RGOmMzAg0PuRAitVfibF
 uIIg==
X-Forwarded-Encrypted: i=1;
 AL+hErFTRWXQxro9YtsWQXgqP1rsqrQ15I/JO8DaYwQYwCfHtoyfBPkfKN0q3EKhm6I/wNVmv1TI8t/9+v4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHtHFoEbv4ixb4+68oE48UGc0xI8M9+sZfVupT0gaWAfZJPxcM+
 7igcA8HP2hjeoFXCVYux0eusggpKYzbo+NYaF/7C73YCE2EkROuj0YKKpxflgXi6rnCS1JGiCa5
 cxXiLZO/NNxsgX0wBhJeK7SqFw5kkocSMDg==
X-Received: from pgcle14-n1.prod.google.com
 ([2002:a05:6a02:8b8e:10b0:ce1:47f7:7b69])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:10d1:b0:42a:1e17:e659 with SMTP id
 adf61e73a8af0-42a1e17e71amr2814917637.44.1797530772229; 
 Thu, 17 Dec 2026 10:06:12 -0800 (PST)
Date: Thu, 17 Dec 2026 18:06:11 +0000
In-Reply-To: <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
 <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217180611.1137866-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>, 
 Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>, 
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, 
 linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey Ryan,

On Thu, 17 Dec 2026 09:01:55 -0600, Ryan Brue wrote:
> Both are valid, thanks. v2 will hold a runtime PM reference until the=20
> work item has run, flush it in pcie_pme_suspend(), and only clear=20
> port->pme_poll if the port=E2=80=99s own PME Status was set.

Instead of scheduling data->work and downgrading the spurious-interrupt
pci_info() globally, clearing PCI_EXP_RTSTA_PME synchronously in
pcie_pme_runtime_resume() under data->lock (with spin_lock_irq) might
be cleaner.

pci_pm_default_resume() has already cleared the port's PMCSR.PME_Status
and pci_pm_bridge_power_up_actions() has already resumed subordinate, so
pcie_pme_handle_request() ends up walking an active bus for nothing and
still shouldn't clear port->pme_poll when no IRQ fired. Clearing
RTSTA_PME directly avoids the pcie_pme_suspend()/D3cold races, keeps
pme_poll intact, and lets hardware raise any PME Pending event via a
normal IRQ.

Thanks,
Priyank
